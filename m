Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285729;
	b=NaNVGdeGVyG38nT3J8L77DzDB9/jxW/im6JWixq/Fn+AqdiWCwgw4/hSks//1Ish1wHQ
	 RCqAnSRmT9hOhOhVCiUJELPPxJ2aeQ4vEksU9FqWt70kFVuD8pEXOI2EQQo9AkOxSNsbT
	 9iU2B7npRqltH/hzmS+j+faeAP7hR0szSFEkdtIkKk/ZpC/2PWW87us4OBZ69DkjXRRwG
	 nkzXiJZKJePW9wlBdHTAEDiQGX8HYHUjtg+O1lvWT7DvsDwc0UCYbTC4w8YJIgm6nhxC2
	 UH0pLgihNRWfuRk7okcp6A4vKf6iFPhVpmVFIOU5CM9JFgfVPl9kxq0QQ4nIuS5ejlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285729;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=gCXIf471ReC/G1CbkfdFqOxJwYv14FIVtIDPOYwRSCQ=;
	b=vFpDB5ptjSoNnTNfWoFEFstlmnbgdlUkdqnjgF+urRbhRTFN3wmsT175bGtjqSw1nLN4
	 R/HcFw/v9u3pMkldxmHVc5IJn8T8WHVAUwfa46U98yhHNW/59dXOzmZTLOOoEZdndTbzM
	 M2Cg4SVJPojVJjGP1WLDyGES7JwnSkqLaBAfuW9tQaKXxlqT7IQXqRKqLToiXVzMdva97
	 O9DaOZ1ndZuticNf/GhNQAQyvqibH3RT+38nB4jskfQ9n5Fk/xcbvrjPxHOmhA1ld9nzL
	 WvSuZ7QlYqLcmuia565ZnW8QdSvChN+qd2HRPuVscDr0b009+aGfsgQ+FLkdVAzuSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=TcDKQBgK;
	arc=none smtp.remote-ip=217.74.67.75
Received: from smtpo75.interia.pl (smtpo75.interia.pl [217.74.67.75])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5841606A32D
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 08:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5841606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=TcDKQBgK
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu,  3 Dec 2026 09:15:24 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: gregkh@linuxfoundation.org,
	bigeasy@linutronix.de,
	nab@linux-iscsi.org
Cc: Slawomir Stepien <sst@poczta.fm>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] usb: gadget: f_tcm: call attach/detach directly instead of through callbacks
Date: Thu,  3 Dec 2026 09:15:05 +0100
Message-ID: <20261203081505.1336691-4-sst@poczta.fm>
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
	t=1796285725; bh=gCXIf471ReC/G1CbkfdFqOxJwYv14FIVtIDPOYwRSCQ=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=TcDKQBgK/E5V7q/jLKgv/6yLM3b/g5wluF7WMjvYtnGyFkG5Tmw06/KL0z3rAlJib
	 b++tixgyXf6LK1dJIOpjI9yRqIUbZfZXAQ12wOUZIY6w482fknXxV23HLauhIvc6Oh
	 UQjtOVuOCOfDZCDcwTBELrDM6ATy7uz98CtYO7wc=

struct f_tcm_opts carried tcm_register_callback and
tcm_unregister_callback so that the legacy g_target driver could
register and unregister its own composite driver when a TPG was
enabled or disabled. As u_tcm.h noted, they were meant to go away
together with that driver.

Only the configfs implementations are left, so fold them into
usbg_attach() and usbg_detach() and remove the pointers. Attaching
cannot fail any more, so make usbg_attach() return void.

Signed-off-by: Slawomir Stepien <sst@poczta.fm>
---
 drivers/usb/gadget/function/f_tcm.c | 41 ++++++-----------------------
 drivers/usb/gadget/function/u_tcm.h | 10 -------
 2 files changed, 8 insertions(+), 43 deletions(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 8f405f0a5cbd..bcd9a60589c5 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1806,20 +1806,17 @@ static struct configfs_attribute *usbg_wwn_attrs[] = {
 	NULL,
 };
 
-static int usbg_attach(struct usbg_tpg *);
+static void usbg_attach(struct usbg_tpg *);
 static void usbg_detach(struct usbg_tpg *);
 
 static int usbg_enable_tpg(struct se_portal_group *se_tpg, bool enable)
 {
 	struct usbg_tpg  *tpg = container_of(se_tpg, struct usbg_tpg, se_tpg);
-	int ret = 0;
 
 	if (enable)
-		ret = usbg_attach(tpg);
+		usbg_attach(tpg);
 	else
 		usbg_detach(tpg);
-	if (ret)
-		return ret;
 
 	tpg->gadget_connect = enable;
 
@@ -2616,20 +2613,20 @@ static void tcm_free_inst(struct usb_function_instance *f)
 	kfree(opts);
 }
 
-static int tcm_register_callback(struct usb_function_instance *f)
+static void usbg_attach(struct usbg_tpg *tpg)
 {
-	struct f_tcm_opts *opts = container_of(f, struct f_tcm_opts, func_inst);
+	struct f_tcm_opts *opts = container_of(tpg->fi, struct f_tcm_opts,
+					       func_inst);
 
 	mutex_lock(&opts->dep_lock);
 	opts->can_attach = true;
 	mutex_unlock(&opts->dep_lock);
-
-	return 0;
 }
 
-static void tcm_unregister_callback(struct usb_function_instance *f)
+static void usbg_detach(struct usbg_tpg *tpg)
 {
-	struct f_tcm_opts *opts = container_of(f, struct f_tcm_opts, func_inst);
+	struct f_tcm_opts *opts = container_of(tpg->fi, struct f_tcm_opts,
+					       func_inst);
 
 	mutex_lock(&opts->dep_lock);
 	opts->can_attach = false;
@@ -2639,26 +2636,6 @@ static void tcm_unregister_callback(struct usb_function_instance *f)
 	unregister_gadget_item(opts->func_inst.group.cg_item.ci_parent->ci_parent);
 }
 
-static int usbg_attach(struct usbg_tpg *tpg)
-{
-	struct usb_function_instance *f = tpg->fi;
-	struct f_tcm_opts *opts = container_of(f, struct f_tcm_opts, func_inst);
-
-	if (opts->tcm_register_callback)
-		return opts->tcm_register_callback(f);
-
-	return 0;
-}
-
-static void usbg_detach(struct usbg_tpg *tpg)
-{
-	struct usb_function_instance *f = tpg->fi;
-	struct f_tcm_opts *opts = container_of(f, struct f_tcm_opts, func_inst);
-
-	if (opts->tcm_unregister_callback)
-		opts->tcm_unregister_callback(f);
-}
-
 static int tcm_set_name(struct usb_function_instance *f, const char *name)
 {
 	struct f_tcm_opts *opts = container_of(f, struct f_tcm_opts, func_inst);
@@ -2696,8 +2673,6 @@ static struct usb_function_instance *tcm_alloc_inst(void)
 	mutex_init(&opts->dep_lock);
 	opts->func_inst.set_inst_name = tcm_set_name;
 	opts->func_inst.free_func_inst = tcm_free_inst;
-	opts->tcm_register_callback = tcm_register_callback;
-	opts->tcm_unregister_callback = tcm_unregister_callback;
 
 	config_group_init_type_name(&opts->func_inst.group, "",
 			&tcm_func_type);
diff --git a/drivers/usb/gadget/function/u_tcm.h b/drivers/usb/gadget/function/u_tcm.h
index 93d3deb9a408..c882acba8d3d 100644
--- a/drivers/usb/gadget/function/u_tcm.h
+++ b/drivers/usb/gadget/function/u_tcm.h
@@ -32,16 +32,6 @@ struct f_tcm_opts {
 	struct mutex			dep_lock;
 	bool				ready;
 	bool				can_attach;
-
-	/*
-	 * Callbacks to be removed when legacy tcm gadget disappears.
-	 *
-	 * If you use the new function registration interface
-	 * programmatically, you MUST set these callbacks to
-	 * something sensible (e.g. probe/remove the composite).
-	 */
-	int (*tcm_register_callback)(struct usb_function_instance *);
-	void (*tcm_unregister_callback)(struct usb_function_instance *);
 };
 
 #endif /* U_TCM_H */
-- 
2.56.1

