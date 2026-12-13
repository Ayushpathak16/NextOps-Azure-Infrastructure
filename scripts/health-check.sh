
#!/bin/bash

set -e

APP_URL="${1:-http://localhost}"

echo "=================================="
echo " NEXTops Health Check"
echo "=================================="

# Check Nginx service
if systemctl is-active --quiet nginx; then
    echo "PASS: Nginx service is running"
else
    echo "FAIL: Nginx service is not running"
    exit 1
fi

# Check HTTP response
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL")

if [ "$HTTP_STATUS" = "200" ]; then
    echo "PASS: Application HTTP response is 200"
else
    echo "FAIL: Application HTTP response is $HTTP_STATUS"
    exit 1
fi

# Check health endpoint
HEALTH_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL/health")

if [ "$HEALTH_STATUS" = "200" ]; then
    echo "PASS: Health endpoint is healthy"
else
    echo "FAIL: Health endpoint returned $HEALTH_STATUS"
    exit 1
fi

echo "=================================="
echo " NEXTops Health Check Successful"
echo "=================================="
