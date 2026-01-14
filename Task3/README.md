## Внешние интеграции (Список требований)

### Требования к безопасности

1. Каждый запрос из Mobile App к Smart Home Gateway должен содержать аутентификационные данные
2. Smart Home Gateway должен определять, имеет ли аутентифицированный пользователь право на выполнение запрошенного действия
3. Персональные данные, хранящиеся в DB (например, номера автомобилей), должны быть зашифрованы
4. Smart Home Gateway должен работать с внешним API по защищенным каналам
5. Smart Home Gateway должен регистрировать все важные события, включая аутентификацию, авторизацию, ошибки и запросы

### Протоколы аутентификации и авторизации

1. Mobile App <-> Smart Home Gateway (Аутентификация): JWT
2. Smart Home Gateway (Авторизация): RBAC (Role-Based Access Control) с хранением данных в auth-service-1
3. Smart Home Gateway <-> Smart Home Platform (Аутентификация): API Key

### Взаимодействие между системами предприятия и внешней платформой

**Аутентификация/авторизация**

1. Пользователь аутентифицируется в Mobile App через auth-service-1 и получает токен JWT
2. Mobile App отправляет запрос в Smart Home Gateway (с токеном JWT)
3. Smart Home Gateway отправляет запрос в auth-service-1 и получает API Key для доступа к Smart Home Platform

**Запросы к Smart Home Platform**

1. Smart Home Gateway отправляет запрос Smart Home Platform c API Key по REST
2. Smart Home Platform возвращает ответ

**Логирование/аудит**

1. Smart Home Gateway логирует все действия

### Диаграммы

![pd_t3_c4_context.drawio.png](pd_t3_c4_context.drawio.png)

[pd_t3_c4_context.drawio](pd_t3_c4_context.drawio)

![pd_t3_c4_container_model.drawio.xml.png](pd_t3_c4_container_model.drawio.png)

[pd_t3_c4_container_model.drawio.xml](pd_t3_c4_container_model.drawio.xml)
