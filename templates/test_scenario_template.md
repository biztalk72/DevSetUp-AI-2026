# Test Scenarios

## Document Info
- **Project**: [Project Name]
- **Date**: [YYYY-MM-DD]
- **Tester**: [Name]
- **Version**: 1.0

---

## Test Environment
- **OS**: [macOS / Ubuntu / etc.]
- **Runtime**: [Node 20 / Python 3.12 / Go 1.22]
- **Database**: [PostgreSQL 16 / SQLite / etc.]
- **Test Framework**: [Jest / pytest / Go testing]

---

## 1. Unit Tests

### Module: [Module Name]
| ID | Test Case | Input | Expected Output | Priority |
|----|-----------|-------|-----------------|----------|
| UT-001 | [Describe test] | [Input data] | [Expected result] | P0 |
| UT-002 | [Describe test] | [Input data] | [Expected result] | P1 |
| UT-003 | [Edge case] | [Boundary input] | [Expected behavior] | P1 |

### Module: [Module Name]
| ID | Test Case | Input | Expected Output | Priority |
|----|-----------|-------|-----------------|----------|
| UT-004 | [Describe test] | [Input data] | [Expected result] | P0 |

---

## 2. Integration Tests

### API Endpoint: [Endpoint Name]
| ID | Test Case | Method | Endpoint | Request Body | Expected Status | Expected Response |
|----|-----------|--------|----------|-------------|-----------------|-------------------|
| IT-001 | [Happy path] | POST | /api/v1/... | `{...}` | 200 | `{...}` |
| IT-002 | [Invalid input] | POST | /api/v1/... | `{...}` | 400 | Error message |
| IT-003 | [Unauthorized] | GET | /api/v1/... | - | 401 | Auth error |

---

## 3. End-to-End Tests

### Flow: [User Flow Name]
| Step | Action | Expected Result |
|------|--------|-----------------|
| 1 | [User action] | [Expected outcome] |
| 2 | [User action] | [Expected outcome] |
| 3 | [User action] | [Expected outcome] |

---

## 4. Performance Tests

| ID | Scenario | Metric | Target | Method |
|----|----------|--------|--------|--------|
| PT-001 | [Scenario] | Response time | < 200ms (p95) | Load test |
| PT-002 | [Scenario] | Throughput | > 1000 req/s | Stress test |
| PT-003 | [Scenario] | Memory usage | < 512MB | Profile |

---

## 5. Security Tests

| ID | Test Case | Category | Expected Result |
|----|-----------|----------|-----------------|
| ST-001 | SQL injection in [field] | Injection | Input sanitized, no data leak |
| ST-002 | XSS in [field] | XSS | Script tags escaped |
| ST-003 | Auth bypass attempt | Authentication | 401 returned |
| ST-004 | Rate limit exceeded | Rate Limiting | 429 returned |

---

## 6. Test Execution Commands
```bash
# Run all tests
[command]

# Run unit tests only
[command]

# Run integration tests only
[command]

# Run with coverage report
[command]

# Run specific test file
[command]
```

## 7. Test Results Summary
| Category | Total | Passed | Failed | Skipped | Coverage |
|----------|-------|--------|--------|---------|----------|
| Unit | - | - | - | - | -% |
| Integration | - | - | - | - | -% |
| E2E | - | - | - | - | N/A |
| Performance | - | - | - | - | N/A |
| Security | - | - | - | - | N/A |

---
*Generated with DevSetUp-AI-2026 workflow*
