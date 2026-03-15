"use strict";
// interface -> named shape for objects
const user333 = { id: 1, name: "User 3", createdAt: new Date() };
const admin333 = {
    id: 1,
    name: "Admin 3",
    createdAt: new Date(),
    permissions: [""]
};
const adminWithMeta333 = {
    id: 1,
    name: "Admin 3",
    createdAt: new Date(),
    permissions: [""],
    meta: {
        active: false
    }
};
