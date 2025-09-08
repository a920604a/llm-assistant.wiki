```python
import asyncio
import time
from functools import wraps

from prometheus_client import Counter, Histogram

# 紀錄各個 endpoint 的 metrics
_METRICS_REGISTRY = {}


def observe_api(func):
    """
    自動包裝 FastAPI 路由：
    - Counter: 呼叫次數
    - Histogram: 延遲時間
    """
    endpoint_name = func.__name__

    # 如果還沒創建，就創建
    if endpoint_name not in _METRICS_REGISTRY:
        _METRICS_REGISTRY[endpoint_name] = {
            "counter": Counter(
                f"{endpoint_name}_total", f"Total requests to {endpoint_name}"
            ),
            "histogram": Histogram(
                f"{endpoint_name}_latency_seconds", f"Latency for {endpoint_name}"
            ),
        }

    counter = _METRICS_REGISTRY[endpoint_name]["counter"]
    histogram = _METRICS_REGISTRY[endpoint_name]["histogram"]

    if asyncio.iscoroutinefunction(func):
        # async function
        @wraps(func)
        async def wrapper(*args, **kwargs):
            counter.inc()
            start = time.time()
            try:
                result = await func(*args, **kwargs)
            finally:
                histogram.observe(time.time() - start)
            return result

    else:
        # sync function
        @wraps(func)
        def wrapper(*args, **kwargs):
            counter.inc()
            start = time.time()
            try:
                result = func(*args, **kwargs)
            finally:
                histogram.observe(time.time() - start)
            return result

    return wrapper


```
```python
# Redis metrics
import time

from prometheus_client import Counter, Histogram

REDIS_GET_COUNT = Counter("redis_get_total", "Total Redis GET requests")
REDIS_SET_COUNT = Counter("redis_set_total", "Total Redis SET requests")
REDIS_LATENCY = Histogram("redis_latency_seconds", "Redis operation latency")
REDIS_ERROR = Counter("redis_error_total", "Redis operation errors")


def monitored_redis(func):
    """Redis decorator"""

    def wrapper(*args, **kwargs):
        start = time.time()
        try:
            result = func(*args, **kwargs)
            # 判斷是 GET 還是 SET
            if func.__name__.startswith("get"):
                REDIS_GET_COUNT.inc()
            else:
                REDIS_SET_COUNT.inc()
            return result
        except Exception:
            REDIS_ERROR.inc()
            raise
        finally:
            REDIS_LATENCY.observe(time.time() - start)

    return wrapper

```
```python
import time

from prometheus_client import Counter, Histogram

# DB metrics
DB_QUERY_COUNT = Counter("db_query_total", "Total number of DB queries")
DB_QUERY_LATENCY = Histogram("db_query_latency_seconds", "DB query latency")
DB_QUERY_ERROR = Counter("db_query_error_total", "Total DB query errors")


def monitored_db(func):
    """DB query decorator"""

    def wrapper(*args, **kwargs):
        DB_QUERY_COUNT.inc()
        start = time.time()
        try:
            return func(*args, **kwargs)
        except Exception:
            DB_QUERY_ERROR.inc()
            raise
        finally:
            DB_QUERY_LATENCY.observe(time.time() - start)

    return wrapper


```