Ceci est un emplacement temporaire pour démontrer où vont des interfaces reliés à une feature.

Doit contenir un répertoire pour les viewmodel, et un répertoire pour les views.


## viewmodel

A view model's main responsibilities include:

- Retrieving application data from repositories and transforming it into a format suitable for presentation in the view. For example, it might filter, sort, or aggregate data.
- Maintaining the current state needed in the view, so that the view can rebuild without losing data. For example, it might contain boolean flags to conditionally render widgets in the view, or a field that tracks which section of a carousel is active on screen.
- Exposes callbacks (called commands) to the view that can be attached to an event handler, like a button press or form submission.


## view
The only logic a view should contain is:

- Simple if-statements to show and hide widgets based on a flag or nullable field in the view model
- Animation logic
- Layout logic based on device information, like screen size or orientation.
- Simple routing logic
