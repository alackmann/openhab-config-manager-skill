# OpenHAB JavaScript Automation Instructions

## Project Overview
This repository contains OpenHAB home automation configuration with JavaScript automation rules. The automation handles lighting, presence detection, climate control, notifications, and various home macros.

## System Architecture
- **Core Platform**: OpenHAB 4.x/5.x with JavaScript Scripting Add-on
- **Rule Engine**: JavaScript-based automation rules in `/automation/js/`
- **Helper Library**: Custom `oh-helper` npm package for common utilities
- **Dependencies**: Node.js modules via npm (openhab, oh-helper)

## Code Standards

### File Structure and Documentation
- **File Headers**: Every automation file must start with a comprehensive JSDoc block describing:
  - Purpose and functionality
  - Key features and capabilities
  - Integration points and dependencies
  - Timing and conditional logic
  - Flow diagrams for complex logic (when applicable)

Example:
```javascript
/**
 * Motion-Based Lighting Control System
 * 
 * This script manages lighting automation based on motion detection:
 * - Master bedroom lights triggered by motion after sunset
 * - Front door lighting when doors open after dark
 * 
 * Key features:
 * - Sunset-based triggering using Astro binding calculations
 * - Timer-based auto-off functionality with motion extension
 */
```

### Rule Structure and Documentation
- **Rule Comments**: Each rule must include a detailed comment block with:
  - PURPOSE: What the rule accomplishes
  - TRIGGER: What events activate the rule
  - CONDITIONS: Any conditional logic or prerequisites
  - LOGIC: Step-by-step explanation of the rule's logic
  - ACTION: What actions are taken

Example:
```javascript
/**
 * RULE: Set correct state on system startup
 * PURPOSE: Ensure correct initial state after system restart
 * TRIGGER: System startup level 100
 * CONDITIONS: None
 * LOGIC: Calculate current values and set status appropriately
 * ACTION: Updates items based on current date
 */
rules.JSRule({
    name: "Initialize values on startup",
    description: "Sets correct status when system starts",
    triggers: [
        triggers.SystemStartlevelTrigger(100)
    ],
    execute: function() {
        // Implementation here
    }
});
```

### Function Documentation
- **JSDoc Format**: All functions must have comprehensive JSDoc comments
- **Parameters**: Document all parameters with types and descriptions
- **Return Values**: Document return types and meanings
- **Error Handling**: Document potential exceptions

## OpenHAB JavaScript API Standards

### Required Imports
```javascript
const { rules, triggers, items, actions, time } = require('openhab');
```

### Helper Library Usage
```javascript
// Import specific utilities from oh-helper
const { sendNotification, getNumericState, updateItemToNow } = require('oh-helper');
```

### Logging Standards
```javascript
// Define logger with meaningful context name
const logger = log('ModuleName'); 

// Use appropriate log levels
logger.info('Standard operation messages');
logger.warn('Non-critical issues or fallbacks');
logger.error('Critical errors that need attention');
logger.debug('Detailed troubleshooting information');
```

### Rule Definition Pattern
```javascript
rules.JSRule({
    name: "Descriptive rule name that explains what it does",
    description: "Concise one-line description for UI display",
    triggers: [
        // Trigger definitions here
    ],
    execute: function(event) {
        try {
            // Rule logic with proper error handling
        } catch (e) {
            logger.error(`Error in rule: ${e.message}`);
        }
    }
});
```

### Trigger Types and Usage
- **ItemStateChangeTrigger**: `triggers.ItemStateChangeTrigger('ItemName', 'oldState', 'newState')`
- **ItemCommandTrigger**: `triggers.ItemCommandTrigger('ItemName', 'command')`
- **GenericCronTrigger**: `triggers.GenericCronTrigger('0 0 8 * * ?')` (daily at 8:00 AM)
- **SystemStartlevelTrigger**: `triggers.SystemStartlevelTrigger(100)` (system fully started)

## Event Object Usage

When a rule is triggered, the script receives an `event` object containing information about the trigger. **Always use the event object when a rule needs to know about the triggering item** rather than directly accessing items by name.

### Event Object Properties

| Property | Trigger Types | Description | Example Usage |
|----------|---------------|-------------|---------------|
| `oldState` | ItemStateChangeTrigger, GroupStateChangeTrigger | Previous state of item | `event.oldState` |
| `newState` | ItemStateChangeTrigger, GroupStateChangeTrigger | New state of item | `event.newState` |
| `receivedCommand` | ItemCommandTrigger, GroupCommandTrigger | Command that triggered event | `event.receivedCommand` |
| `itemName` | Item****Trigger, Group****Trigger | Name of triggering item | `event.itemName` |
| `groupName` | Group****Trigger | Name of group whose member triggered | `event.groupName` |

### Event Object Best Practices

#### ✅ Correct Usage - Use Event Object
```javascript
rules.JSRule({
    name: "Handle motion sensor changes",
    triggers: [
        triggers.ItemStateChangeTrigger('Motion_Sensor_1'),
        triggers.ItemStateChangeTrigger('Motion_Sensor_2')
    ],
    execute: function(event) {
        // Use event object to identify which sensor triggered
        const sensorName = event.itemName;
        const newState = event.newState;
        const oldState = event.oldState;
        
        logger.info(`Sensor ${sensorName} changed from ${oldState} to ${newState}`);
    }
});
```

### Item Operations
- **Getting Items**: `const item = items.getItem('ItemName');`
- **Sending Commands**: `item.sendCommand('ON');`
- **Posting Updates**: `item.postUpdate('OFF');` 
- **State Checking**: `if (item.state === 'ON')` or `if (item.state.toString() === 'value')`

### Timer Management
```javascript
// Timer variable declaration (at module level)
let myTimer = null;

// Timer creation and cancellation pattern
if (myTimer) {
    myTimer.cancel();
}

myTimer = actions.ScriptExecution.createTimer(
    new Date(new Date().getTime() + (5 * 60 * 1000)), // 5 minutes
    function() {
        // Timer action
    }
);
```

## Naming Conventions

### Items and Variables
- **OpenHAB Items**: Use PascalCase with underscores (e.g., `Motion_Deep_Sleep_Mode`)
- **JavaScript Variables**: Use camelCase (e.g., `garageDoorTimer`)
- **Constants**: Use UPPER_SNAKE_CASE (e.g., `LOW_BATTERY_THRESHOLD`)

### Rule Names
- Start with action/purpose
- Be descriptive and specific
- Use title case for readability

## Error Handling and Resilience

### Mandatory Error Handling
```javascript
execute: function(event) {
    try {
        // Main rule logic
        const item = items.getItem('ItemName');
        if (!item) {
            logger.warn('Item not found: ItemName');
            return;
        }
        // Continue with logic
    } catch (e) {
        logger.error(`Error in rule name: ${e.message}`);
    }
}
```

### State Validation
```javascript
// Check for null/undefined states
if (item.state === null || item.state.toString() === 'NULL' || item.state.toString() === 'UNDEF') {
    logger.warn(`Item ${itemName} has invalid state`);
    return;
}
```

## Helper Library Management (`oh-helper`)

### Available Helper Functions
```javascript
// Send notifications
sendNotification("Alert message here");

// Get numeric value safely with fallback
const batteryLevel = getNumericState('BatteryItem', 0);

// Update item timestamp to current time
updateItemToNow('LastSeenItem');
```

## Configuration and Feature Flags

### Configuration Items Pattern
- Use `Config_` prefix for configuration items
- Always check configuration before executing features:

```javascript
if (items.getItem("Config_Automation_Lights_Outside").state === "OFF") {
    logger.info(`Rule not starting. Disabled via config`);
    return;
}
```
