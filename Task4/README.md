## Защита доступа к кластеру Kubernetes

### Группы пользователей

| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| Название роли, которое отвечает требованиям RBAC в Kubernets. | Укажите права, которые необходимо выдать этой роли. | Выделите группы пользователей в организации, которые нужно связать с этой ролью. |
| smart-home-ns-admin | get, list, watch, create, update, patch, delete на все ресурсы в namespace smart-home | smart_home_administrator |
| smart-home-ns-developer | get, list, watch | smart_homer_developer |
| --- | --- | --- |

### Создание и проверка

**Создать пользователей**

```
sh ./1_create_users.sh
```

```
Generating RSA private key, 2048 bit long modulus (2 primes)
.+++++
..................................................+++++
e is 65537 (0x010001)
Signature ok
subject=CN = system:user:user1, O = smart_home_administrators_team
Getting Private key
User "user1" set.
Context "user1-context" created.
user1 created. Context: user1-context
Generating RSA private key, 2048 bit long modulus (2 primes)
........................................................................+++++
..............................................+++++
e is 65537 (0x010001)
Signature ok
subject=CN = system:user:user2, O = smart_home_developers_team
Getting Private key
User "user2" set.
Context "user2-context" created.
user2 created. Context: user2-context
Done
```

**Создать роли**

```
sh ./2_create_roles.sh
```

```
Namespace smart-home exists
role.rbac.authorization.k8s.io/smart-home-ns-admin created
role.rbac.authorization.k8s.io/smart-home-ns-developer created
Done
```

```
kubectl get roles -n smart-home
NAME                      CREATED AT
smart-home-ns-admin       2026-01-14T12:48:17Z
smart-home-ns-developer   2026-01-14T12:48:18Z
```

**Создать RoleBinding**

```
sh ./3_role_bindings.sh
```

```
rolebinding.rbac.authorization.k8s.io/smart-home-ns-admin-binding created
rolebinding.rbac.authorization.k8s.io/smart-home-ns-developer-binding created
Done
```

```
kubectl get rolebindings -n smart-home
NAME                              ROLE                           AGE
smart-home-ns-admin-binding       Role/smart-home-ns-admin       2m18s
smart-home-ns-developer-binding   Role/smart-home-ns-developer   2m18s
```

```
kubectl config get-users
NAME
minikube
user1
user2
```
