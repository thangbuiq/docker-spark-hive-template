#!/bin/bash
set -e

# Init DB
/usr/share/hue/build/env/bin/hue syncdb --noinput
/usr/share/hue/build/env/bin/hue migrate

# Create superuser if missing
/usr/share/hue/build/env/bin/hue shell <<EOF
from django.contrib.auth.models import User
if not User.objects.filter(username="jovyan").exists():
    User.objects.create_superuser("jovyan", "jovyan@example.com", "admin123")
EOF

# Hand off to original entrypoint (Hue startup)
exec ./startup.sh
