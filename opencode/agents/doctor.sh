#!/usr/bin/env bash

agents="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo
echo "🩺 veryfying 'system'"
echo
"$agents/doctor/system.sh"

echo
echo "🩺 verifying 'provides'"
echo
"$agents/doctor/provides.sh"
