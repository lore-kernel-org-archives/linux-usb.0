Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223152;
	b=tpb6qB4l592Df0ecHmstiCGoh7c46x1Bt1AFpEPzaZ7MWSiqhV+OjL9APKB2m5dSC1fi
	 QejOno8kGufCFDu6Hcvmt+5THSKhfKHFIw1co/x6K7uPc8k8/RkuibY0QtKki9UWTVvfC
	 qqlcK9nebVQPP4MgKzIWJaWzkaee6is+EXsdnQO0mmLURCj6ffGvsNiyiTL58L5WJ81aa
	 97YAbl/YK3OC55QHJ/tcK+wd38DNc4kvFSOc/iDkGl3Q85r4skFdiF/mXdkGDsqSsHk0j
	 47JxVjwjeyvDNVJloHUJiBnqQxxPMPYLXTWnvCof5wd6+TATBr6p9W3OGcfWS67MmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6+ETkN+6dLehodbqC1WZDB4dCfxo/VpvZ3+DFH1LMVg=;
	b=0FAZGIlmVgzBEkYAkeOydeCWXgZRlg5YwDLmWQuAnJz89RPjs2rkHPC7YWnbjFc0IzQV
	 dwgd731jaHWdAIkqQ8Kqsr+xf4gaIklS3Wj8S3+um6PtazC++KGYLxWaFPY77h+vpNc/V
	 v9QRJ5AoxTAjIGxrRX4K7CeiLIDnImLqyNpVvjDAO4pTwhEAXqz5mmeGe/lpPdUVnPCLF
	 QuHdoiKjb3lGIPrjMjyj6KB3yhb7rGxg90R+XU5dvAW8G8pH80rhL30Kb+gArw1W2JiTY
	 wfT1IXVbZi83odtUYweJcp0AKPqvpRBiRgqgems9fT3aEAixwQNSHQ2OPnw5ktlnhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOmFRRt4;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71112606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOmFRRt4
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1989445a12.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 10:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223152; x=1798827952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6+ETkN+6dLehodbqC1WZDB4dCfxo/VpvZ3+DFH1LMVg=;
        b=mOmFRRt4LPdYk0wyh28Z5mwJ8bLK2dTqjHX2f5KCK5ahr6WumfOZugFVpRwevbCVa5
         6LTFmQcbFXCQTCHisHm/0HvtC+5B7xUEfXo1XCWTL0PVukAlLKqhhhExcYlHOtKNvkju
         9XaiN7B1M/dn1e9Y6a8kvxIgIW4F2DxaqHgUuUp+Xyc3USyXQ2FKglnJ7HXTQF7Hm8+S
         StCafNoxNBgmr2LutqPG8LJxgf2VTzSkI7+Gzf4K0+YkjKy1EJ4DiK+CiwinFg2K5y/+
         n07LBedCbdYPq4gg94AQNtt85y4BvduXzxkzKWyR/3nw0NPTRjnN2ldkVma0Sd1E7wS6
         UkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223152; x=1798827952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+ETkN+6dLehodbqC1WZDB4dCfxo/VpvZ3+DFH1LMVg=;
        b=sXKw6BHqle6qJbvb4rWAtgtt9BkZtPKPx8/GcbOKE5U6MF7cSeqslyNKQaXq6/nsGX
         g6nYraVETttfwYMxDlt+LGUgSDMDVhMIH+wxFVn8OQ5lpNn8m15ieFdYs3KaMf/NsDKz
         xS3l4EhB0EJkjxtf3aclWKU7JZhRaeh9psICZrc/KBbv7xiAHHORwbJeRGZ9g0WinwhZ
         EpDBbUBOPH/f4BPK+m0v6hb++0QME2PQA/M6krUKhYTvEh1dd7TcxtzBZ6IbA1tZDdXj
         WmJv9E1nNFKvgw6k6NvxKvbSRPeYvq88Bld3jmiM0NpDwXwco8Kf1Ep31/mJecdpXrT5
         g4AA==
X-Gm-Message-State: AB4q+uGdfz53czlZu17m6k95C8iKos0rTU+wDIP3TmNMlgI19MRS1GOH
	y65/1sxMTCuo8GFgbBbng9cW+4AdB/eXnHqrht9SpzMCnO8GWxwE2ZW9lQ3YdmM++tuiAU4=
X-Gm-Gg: AZFdTZcpjxhgKWFu8SZAh7q/Abz1so2khJxH5sEt4DntE0AKxz5CpMO+39Nn/pjmE+e
	zsfCJ9PXjiV6KzatPFU3FnYEJuZtynblKURPSS7cFrql+/lPuTR9OY14Yk/W3CgnUy35nsjcDGS
	+MuT08i8pRr3RQl/LvkQg0muOHFltE00jRINrvvKrbqAMhsclD0W6zR+uPQYt1kmtb1XgHfnqFm
	Bev8ebBLUasBkn6OAo1x0F0bWIz6hnDjD+E+8rlPoG+je+yZ6PaePwEXzq9nPKQMR1BWrLXuNiy
	VyQEbM3BPTl4hCfXZnMzQwczzx3036sjTJFkKe9Jr+6SgS8mRFyAHVEIX2hKQt1vPnGfwXiKcH8
	QIbsXcYom+Qz92Wjd79Wsm/3xGCTz6XVjfn2OYj6/jsUknkp0Co5Bx/U1xYWPnDJEcFiytmdHjP
	AY/YZ2sZGlJPZF/7W7i6qTFJW0F5cLkCCgyAJKNzSEtOW2gqBlG4ZFZ+4BQzT+tqaUEt577XPbm
	NFEssDYqXjwUusDnVOjdk1XgoNd2qKQi0RyUA+8wG5DHs+6GgJUZzxvj9bJ9mIuFPxuasGlWsXy
	kYw+xFsvNU/Oes5I4CQms2Oi9z+XNlpesJ6TF9kbR/F/gIljzUiTf75CQXXw/1YOEDK4aKJL5JM
	sV895EYRYOGzbGdRZr/bbk1EbOqnKbt56Kv7VfrCRkTO4jktKvg==
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr6952244a91.37.1798223151590;
        Fri, 25 Dec 2026 10:25:51 -0800 (PST)
Received: from [127.0.0.1] (ec2-18-236-98-174.us-west-2.compute.amazonaws.com. [18.236.98.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm34139495a91.12.2026.12.25.10.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:25:51 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 20:25:50 +0200
Message-ID: <1798223150.9685-1-zeroxjacks@gmail.com>
In-Reply-To: <1798221552.1609-1-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com>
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

usb: gadget: f_tcm: detach the tpg before freeing it on rmdir

The fabric drop callback frees the usbg_tpg without going through
fabric_enable_tpg(), so a gadget that is still bound keeps dereferencing
fu->tpg (usbg_bot_setup, bot_submit_command, usbg_submit_command,
usbg_submit_cmd) after the object is gone.  Detach first, which
unregisters the gadget the same way enable=0 does.

v2:
 - Detach unconditionally instead of testing tpg->gadget_connect.  The
   drop path does not need the flag: usbg_detach() is a no-op when
   nothing is bound (unregister_gadget() returns -ENODEV when no UDC is
   set), and it is the same call the enable=0 path already makes.
   Reported by review as a race on gadget_connect between concurrent
   enable stores; I could not construct that interleaving, because
   se_tpg->enabled is only updated after fabric_enable_tpg() returns,
   which keeps opposite-direction stores from being in flight together,
   but removing the read makes the question moot and drops a plain u32
   written outside any lock from the teardown path.
 - Moved the forward declaration of usbg_detach() up to the drop path
   that needs it and deleted the now-redundant one further down, rather
   than adding a second declaration.

tpg->gadget_connect has no readers left after this change; removing the
field is a separate cleanup.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
KASAN on the unpatched 7.4.0 tree:

  BUG: KASAN: slab-use-after-free in tcm_setup+0x247/0x5f0
  Read of size 4 at addr ff11000003b66460 by task swapper/0/0
  Call Trace:
   kasan_report+0xaf/0xe0
   tcm_setup+0x247/0x5f0
   composite_setup+0xdcf/0x7770
   configfs_composite_setup+0xce/0x130
   dummy_timer+0xfef/0x2c10
  Allocated by task 1:
   usbg_make_tpg+0x1b0/0x460
  Freed by task 1:
   kfree+0x1a9/0x380
   config_item_cleanup+0xe0/0x1d0
   configfs_rmdir+0x407/0x8d0

Reproduced on Linux 7.4.0 with KASAN and dummy_hcd: create the tpg,
write the nexus, enable, bind the UDC so the host enumerates and
usb-storage binds, rmdir the tpg, then rebind usb-storage so it sends a
fresh GET_MAX_LUN.  tcm_setup+0x247 is the atomic_read() of
fu->tpg->tpg_port_count in usbg_bot_setup().
The same sequence on the same tree with this hunk applied produces no
KASAN report.

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index 3af2841..7dce347 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct se_wwn *wwn,
 }
 
 static int tcm_usbg_drop_nexus(struct usbg_tpg *);
+static void usbg_detach(struct usbg_tpg *);
 
 static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 {
@@ -1756,6 +1757,15 @@ static void usbg_drop_tpg(struct se_portal_group *se_tpg)
 	unsigned i;
 	struct f_tcm_opts *opts;
 
+	/*
+	 * A tpg can be dropped while the gadget is still bound: the rmdir path
+	 * never calls fabric_enable_tpg(), so nothing else detaches first.
+	 * Detach here rather than testing tpg->gadget_connect, which is written
+	 * outside any lock.  usbg_detach() is a no-op when nothing is bound and
+	 * is the same call the enable=0 path makes.
+	 */
+	usbg_detach(tpg);
+
 	tcm_usbg_drop_nexus(tpg);
 	core_tpg_deregister(se_tpg);
 	destroy_workqueue(tpg->workqueue);
@@ -1826,7 +1836,6 @@ static struct configfs_attribute *usbg_wwn_attrs[] = {
 };
 
 static int usbg_attach(struct usbg_tpg *);
-static void usbg_detach(struct usbg_tpg *);
 
 static int usbg_enable_tpg(struct se_portal_group *se_tpg, bool enable)
 {

