Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231924;
	b=Z0t03uZ/1dTQYoHmYIs3yH8j3l+QA3X3ksY4wPOJqPwZYZwmm6J8v7w2c+pFXPKTNRNi
	 DCfd1ZNHalwp8PR97ej8B+sUDUZA5Tc3W2xfBma4P4WzVzZFOA38WMMMgAEi0GinuQckm
	 4T5VxUYk/jnvMCGgebrkdVajO+0QR8/dq4YfslWw6iiCszM3Ti+ZLnWbUyFMnf6kBen1p
	 woQtLu1fjJi8yy4hbdpGo7x85a8TWMCHRJwI951TPsqGAo/qeMZzqihIsK2RLuV3FqAUU
	 tL6aLD7UNbd1inJMv5zUZQJkJvaLU7zkgusPfZgzZA4s2J/YAMs+vmLuKtpb+KKzMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
	b=ZBTzHEgZGSNxrgNfCI2RfrSG/iMCaJoebzNeW8yGh6kL4JIDbEHcBIgQEPIM8zvGn0KH
	 WGgx6vqbvrDMIzgMgkvieThkKaAOlDAE4Q8kjOsN6oVwzjgQhtHiGjrU2LZKplCfiERkD
	 qw5pstOmJ3rADMq9MHSl1Z5NG/MkkXPp+rLfYG4JrKLT85CdXozCMDwZCkhYTbAmJsTMD
	 Hd66Ak1UrIJCEKTLQjNhors1lpPEdEZ7R3JhBIuLKI2JoCKI7jz/+FmtPlCkRaAzHnAXX
	 x4tfgv7FFz7XErUqp8NNYAsUsRJccTlUo9Y4zxe/Wr3hXQA+cd6o/IRWCUNhqEM2Hng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZESWB8h;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7CC606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZESWB8h
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce4650c0019so310413a12.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231923; x=1798836723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
        b=ZZESWB8hCCzbnuiJhTuztJyf8cCaBK4DEwPU4iR/81OtK+boDsyTZ4OWQRU3bokg02
         2po+X+0B2Y+ddqQ6r4vxLwZOJENdBQquKVxSzRnuDEYCCRO5yXdXaAzFp92KBxL6r3Hh
         KY+vtZQIYRRm66TbqtbEHR2BVM9vZYFv/RtRJ/BDHkEti+pjLLvNvTiyoz+FxJpP6TjH
         LwTr3bwnispIEPoChSyMhxNM1nCP/IzWZcpRe6NDDfrmBFnydYyLfWXW13EdQ6G0qwFz
         HwuyJABZthvsY28kt5tNfUwkUYBiHZZMzvQRnqbemGNsCnksq8zDPq7JUx3DzXtNB9FM
         1AmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231923; x=1798836723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HL8EyEnO2KV2y9Jgb2MwJoccobhOjQwxD7QA7WjWUlE=;
        b=w2kCRgFQ9aFvou3u1PJI5Hhobgkc+OBAVhbor9w24mWHw9NvaV+XrHwfDlI4tszCuf
         nie/Y9L2iibrG4OwZ6PJkEdpcyYrzj4KH+8/uqQtRmc5e+5v/Lv4maeLgJlExgDOkIGk
         zlobN1lw0OUVrQCaIEyTCWo7nkqiaWykXSDJ9VE3scsUB81a/wA/chKPfoMya+svC4WG
         JU7S2OCHRpL0eJoVRVJAxKVV4ATAeLCB1UX8x6kkEdeW5fWtJ8ioyqzIrCR21QOmHF3g
         W7JLQ8fM9HJQgSAkKmVOdjPrJpFSEKfEx8P2pY8cUJti9oAy/rBOOaQsdb0SGAddF+Fo
         dDkg==
X-Gm-Message-State: AB4q+uEEseaByG6X3D2hzUqkrrxqZyNe0K+qg3XQbLOd86P9EBmhlWBp
	yYcYQm2unwdl/B78dt4JfNbI+JiirkXaaCjDRnZEPodAUYB5f0aEMTU=
X-Gm-Gg: AZFdTZfd7YaQ8H6e35BdJRGt+s57HL1/nGmI4k3UXdyKrgMC2KHNXfaqq9xZSFopKjT
	b05s7UIkYbDyHtDzrZAm/3gRa7SXVyh/eECHGyt4U2ZFHeS9aJuvWBKjlRnd/pYeJkZ/wL7gDfq
	YnckmICjEHZkkiEZ2AR65Blcj7qoL0w8zdEejJ1TlQ4KFieii61oa+AL14/7c/JUUvsF47Mvh0y
	EvRL6sg+K6bgv/GucNGs1rniahU1GVFbJ2fe4gNCCOLcMSxCOLX4DTErZvNGk31iq4EDdCCJY79
	1nn/avcOkNpBHP8N7VH6e1bg+xHkhIss7o0+2fM/tyWo8uYT9SzUL32Fi+gKSQIG5rNH7JKQ68z
	Zt+WdoYZNQ2YPLI3vCRKmH/5I3bmWEZNbYneX7yj3JKSNQ/ShAmE+iWKFGYYGMLx4sESv5i58Ib
	yzsgVatR9shw90A2gvj9LBK9rd8JlzBMD3lX6YRJmcT9SKP9/x+pi43xt2xjwwHa7PdeW9dH7p8
	emG/TVoUVc9xSvFRkAxawLOg0QHUVm63z8xBa69Wnm9nLemRj0Q26hMtZ4lghud71LqiJ03VhWk
	zZ5+nvzUfZ0FvTCKMgxcCl620Y7L5ObkEL5dkEgj7qTTTaU=
X-Received: by 2002:a05:6a20:7f95:b0:3fa:b8d1:8a67 with SMTP id adf61e73a8af0-430dd032af6mr9320370637.7.1798231922642;
        Fri, 25 Dec 2026 12:52:02 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm654822a12.13.2026.12.25.12.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:52:02 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 22:51:59 +0200
Message-ID: <1798231919.3157-2-zeroxjacks@gmail.com>
In-Reply-To: <1798228673.3800-2-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com> <1798228673.3800-2-zeroxjacks@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usbg_drop_tpg() frees the usbg_tpg, but configfs drops a tpg without going
through fabric_enable_tpg(), so a gadget that is still bound keeps the
object in fu->tpg and dereferences it in usbg_bot_setup(),
bot_submit_command(), usbg_submit_command() and usbg_submit_cmd() after it
is gone.

Detach first, when the tpg is still connected.

Dropping a tpg that is enabled therefore unbinds the whole composite
gadget, every function in it and not only f_tcm, exactly as writing 0 to
the tpg's enable attribute does today; composite has no per-function
detach.  A tpg that is not enabled is untouched.

The flag is read with READ_ONCE() because usbg_enable_tpg() writes it
outside dep_lock.  A concurrent store cannot be in flight, since
configfs_rmdir() holds frag->frag_sem for write while the enable store
takes it for read, so the read is not racy.

The check is load bearing on the legacy g_target path.  There the
unregister callback is usb_composite_unregister() (tcm_usb_gadget.c:135),
not f_tcm's own, so it reaches usb_gadget_unregister_driver() and
driver_unregister() with no "already unbound" test: unregister_gadget()
returns -ENODEV once udc_name is clear (configfs.c:256), but
driver_unregister() only rejects a driver that never registered, by testing
drv->p (drivers/base/driver.c:197), and drv->p still points at the freed
driver_private after the first unregister (bus_remove_driver(),
drivers/base/bus.c:889, driver_release() at :134).  Detaching
unconditionally would unregister that driver a second time and use the
freed structure.

The detach takes opts->dep_lock and then gi->lock inside
tcm_unregister_callback(), while the bind path holds gi->lock across
usb_gadget_register_driver() and takes dep_lock in tcm_bind().  That order
is already there for the enable=0 path; this patch adds rmdir as one more
caller of the same sequence, under configfs locks that
config_usb_cfg_unlink() already takes above gi->lock, so it introduces no
new order.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>

---
v4:
 - Detach only when the gadget is still connected, with READ_ONCE() on the
   flag.  An unconditional detach double-unregisters the legacy g_target
   driver, whose callback is usb_composite_unregister() and has no
   already-unbound guard: driver_unregister() then walks a freed
   driver_private.
 - Say why the read is safe: configfs_rmdir() excludes enable stores on the
   same fragment.

v3:
 - Say plainly that dropping an enabled tpg unbinds the whole composite
   gadget, all functions and not only f_tcm, exactly as enable=0 does, and
   that a tpg which was never enabled is untouched.
 - Note the dep_lock/gi->lock order and why rmdir does not add to it.

v2:
 - Move the forward declaration of usbg_detach() up to the drop path that
   needs it and delete the now-redundant one, rather than adding a second.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..692992c 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,24 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * A tpg can be dropped while the gadget is still bound: rmdir never
+	 * goes through fabric_enable_tpg(), so nothing else detaches first and
+	 * the command paths keep dereferencing fu->tpg after this function
+	 * frees it.  Detaching unbinds the whole composite gadget, not just
+	 * this function.
+	 *
+	 * The flag is read with READ_ONCE() because usbg_enable_tpg() writes it
+	 * outside dep_lock; a store cannot be in flight here, since
+	 * configfs_rmdir() holds frag->frag_sem for write while the enable
+	 * store takes it for read.  The check matters on the legacy g_target
+	 * path, whose unregister callback is usb_composite_unregister(): unlike
+	 * unregister_gadget() it has no already-unbound guard, and a second
+	 * driver_unregister() uses a freed driver_private.
+	 */
+	if (READ_ONCE(tpg->gadget_connect))
+		usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);
@@ -1826,7 +1845,6 @@ static struct configfs_attribute *usbg_wwn_attrs[] = {
 };
 
 static int usbg_attach(struct usbg_tpg *);
-static void usbg_detach(struct usbg_tpg *);
 
 static int usbg_enable_tpg(struct se_portal_group *se_tpg, bool enable)
 {

