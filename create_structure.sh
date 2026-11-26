
#!/bin/bash

# Create App structure
mkdir -p lib/app/{routes,theme}

# Create Core structure
mkdir -p lib/core/{constants,errors,network,services,utils,widgets}

# Create Shared structure
mkdir -p lib/shared/{widgets,models,extensions}

# Create Authentication feature
mkdir -p lib/features/authentication/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Dashboard feature
mkdir -p lib/features/dashboard/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Inventory feature
mkdir -p lib/features/inventory/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Orders feature
mkdir -p lib/features/orders/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Staff feature
mkdir -p lib/features/staff/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Notifications feature
mkdir -p lib/features/notifications/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Settings feature
mkdir -p lib/features/settings/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,screens,widgets}}

# Create Assets
mkdir -p assets/{images,icons,fonts}

# Create Test structure
mkdir -p test/{core,features}

echo "===================================="
echo "Aura Commerce Admin structure created!"
echo "===================================="
