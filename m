Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285731;
	b=z9yEw/iNXX/zO1CiIBVxxPsCs3JGz8f0JGnYEolQkdfHaC0i8iUjqzkB7fnnCvgnoQaO
	 pkc8JTAF26gc2x2iXSPHv4OGvs1zr/3hUKvzycQmiz8/wpcU36xspJE6dUSLgeDuN6ieC
	 42P+d8E/mRjfCgquNuMx8BYDYzuXoMP0XJrn9o72brtriPPSLi0lG++HSHPki/9tkXIy4
	 rqyO+lHHGLbDE81OZVEHdJh0SKxxPgxL7/VmDmPGnVQAb1D16stbc7x0hEL+24JOduUtj
	 aIpnSqddhqdMNFaIzVlpOzfcIuUOX4ibVd0Ppd78QGhFFWdKFT6jVmOfjOjITPqGCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285731;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=7R4oFol0IPh1mUVz9TztQnhDg8jRthRfFiDriwHg8RA=;
	b=zM9iw8BLK7rk8dpPF7SIyaiSoR7y4XQoKegL5eZH9mHOyEFeMbqRVRBreJXMSsAbjuKx
	 P/ymPdh5BAd70kyJt4KkCDOJY5nadhFKzyeB1b/zk8aXvcUCGU3LnoLId5gMt5VXSudBP
	 ZOpljFqln0acJDylFnainF8QNma0KWjH4ubxPJokwXjV/LCBZLZYm5iyO7L9DzMKlhbNw
	 p53835DDNpUZiPYL616Ze36cSsD6wub1J0xcdf11kJ59khy/29SWsXIR584lTCz/Dt27J
	 mIa2PWA5y0vnV13qBguxNGeFkrRX4KVFCNZ0CuBVI/l5tlWoVxXdIARRNQxf5nlvUrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=ZmkBXmzB;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DCB606A33A
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 08:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DCB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=ZmkBXmzB
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu,  3 Dec 2026 09:15:23 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: gregkh@linuxfoundation.org,
	bigeasy@linutronix.de,
	nab@linux-iscsi.org
Cc: Slawomir Stepien <sst@poczta.fm>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] usb: gadget: f_tcm: drop dependent-module support
Date: Thu,  3 Dec 2026 09:15:04 +0100
Message-ID: <20261203081505.1336691-3-sst@poczta.fm>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203081505.1336691-1-sst@poczta.fm>
References: <20261203081505.1336691-1-sst@poczta.fm>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1796285724; bh=7R4oFol0IPh1mUVz9TztQnhDg8jRthRfFiDriwHg8RA=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ZmkBXmzBEDLAZGHKaAOrY5khot61cCVmtagUFb89pHFrmtZUTfNlO2wU/dTgUZgwx
	 QUXjRD1wiZ2bVGbH6gMn3rNSNzy8S+EgZJ0NTgwbyVPLjtNtQlWKpuQ6f8GRXJKBeW
	 dkWgQ50lmF6ZGHS/IGbzK5KhXiV9V7ai6LMVzBgo=

The dependent module was only used by the legacy g_target driver, which
had no configfs item that a TPG could depend on. Instead, f_tcm pinned
the g_target module with try_module_get() while a TPG existed, so the
function instance and the attach/detach callbacks it provided could not
go away underneath the TPG.

With g_target gone, every function instance is a configfs item, and the
TPG keeps it alive with configfs_depend_item_unlocked(). Remove
has_dep, dependent and the try_module_get()/module_put() calls.

usbg_drop_tpg() took dep_lock only to read has_dep, as
configfs_undepend_item_unlocked() just takes configfs_dirent_lock, so
drop dep_lock there. Update the kerneldoc of dep_lock and ready, which
still described the dependent module.

Signed-off-by: Slawomir Stepien <sst@poczta.fm>
---
 drivers/usb/gadget/function/f_tcm.c | 40 +++++++++--------------------
 drivers/usb/gadget/function/u_tcm.h | 10 ++------
 2 files changed, 14 insertions(+), 36 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 469939a3329c..8f405f0a5cbd 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1678,23 +1678,16 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 	if (!READ_ONCE(opts->ready))
 		goto unlock_inst;
 
-	if (opts->has_dep) {
-		if (!try_module_get(opts->dependent))
-			goto unlock_inst;
-	} else {
-		/*
-		 * configfs_depend_item_unlocked() may acquire the configfs
-		 * root inode lock when the target belongs to a different
-		 * subsystem. Calling it under dep_lock would create a
-		 * circular dependency:
-		 *   dep_lock -> configfs inode lock -> su_mutex -> dep_lock
-		 */
-		ret = configfs_depend_item_unlocked(
-			wwn->wwn_group.cg_subsys,
-			&opts->func_inst.group.cg_item);
-		if (ret)
-			goto unlock_inst;
-	}
+	/*
+	 * configfs_depend_item_unlocked() may acquire the configfs root inode
+	 * lock when the target belongs to a different subsystem. Calling it
+	 * under dep_lock would create a circular dependency:
+	 *   dep_lock -> configfs inode lock -> su_mutex -> dep_lock
+	 */
+	ret = configfs_depend_item_unlocked(wwn->wwn_group.cg_subsys,
+					    &opts->func_inst.group.cg_item);
+	if (ret)
+		goto unlock_inst;
 
 	tpg = kzalloc_obj(struct usbg_tpg);
 	ret = -ENOMEM;
@@ -1729,10 +1722,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 free_tpg:
 	kfree(tpg);
 unref_dep:
-	if (opts->has_dep)
-		module_put(opts->dependent);
-	else
-		configfs_undepend_item_unlocked(&opts->func_inst.group.cg_item);
+	configfs_undepend_item_unlocked(&opts->func_inst.group.cg_item);
 unlock_inst:
 	mutex_unlock(&tpg_instances_lock);
 
@@ -1765,13 +1755,7 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 		opts = container_of(tpg_instances[i].func_inst,
 			struct f_tcm_opts, func_inst);
 		opts->tpg = NULL;
-		mutex_lock(&opts->dep_lock);
-		if (opts->has_dep)
-			module_put(opts->dependent);
-		else
-			configfs_undepend_item_unlocked(
-				&opts->func_inst.group.cg_item);
-		mutex_unlock(&opts->dep_lock);
+		configfs_undepend_item_unlocked(&opts->func_inst.group.cg_item);
 	}
 	mutex_unlock(&tpg_instances_lock);
 
diff --git a/drivers/usb/gadget/function/u_tcm.h b/drivers/usb/gadget/function/u_tcm.h
index 68ce03d3fb6f..93d3deb9a408 100644
--- a/drivers/usb/gadget/function/u_tcm.h
+++ b/drivers/usb/gadget/function/u_tcm.h
@@ -18,13 +18,9 @@
 struct usbg_tpg;
 
 /**
- * @dependent: optional dependent module. Meant for legacy gadget.
- * If non-null its refcount will be increased when a tpg is created and
- * decreased when tpg is dropped.
- * @dep_lock: lock for dependent module operations.
- * @ready: true if the dependent module information is set.
+ * @dep_lock: protects @can_attach.
+ * @ready: true once the function instance has been given a name.
  * @can_attach: true a function can be bound to gadget
- * @has_dep: true if there is a dependent module
  * @tpg: target portal group associated with this function instance. Set
  * when the TPG is created, before it can be enabled, and cleared after it
  * has been detached, so it never changes while the function is bound.
@@ -33,11 +29,9 @@ struct usbg_tpg;
 struct f_tcm_opts {
 	struct usb_function_instance	func_inst;
 	struct usbg_tpg			*tpg;
-	struct module			*dependent;
 	struct mutex			dep_lock;
 	bool				ready;
 	bool				can_attach;
-	bool				has_dep;
 
 	/*
 	 * Callbacks to be removed when legacy tcm gadget disappears.
-- 
2.56.1

