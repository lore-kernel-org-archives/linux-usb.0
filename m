Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985049;
	b=X1YJ4daoWoeCBcfJzAx32qLLJ+de5haNO7PzMtqky3Ny+Y2UJapHPj4OSHBGtsj6mlQo
	 S2Y5rE50eTjfqKSBRgF+QLnRtoRuHC1f+hgYjPofkJvqixTLYfjMfcDyUbBXjwTT6x8/R
	 XZb0iE48LNUm1umofxWtm+eI1tTdE4YzF/de5Au8dJRmmo/uh8+N1orw04RaVQQ9FjJAm
	 CezN9PkS3eNI/32jGKt12HIWgsJn3Dsc0P4uVu6/NDy2kH/CT3WmKGUJM3YoEc86DY0Hg
	 ShpMBod/+Lo0MEpPw+1Jj0gVbsCn31B33NdsI3Fp2iO46dzcfIHKVjzUP8kB9dwLSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ahutdwFFX9YPpPjDONiK4AYs9xkoZI5RIlt2sFp0lHw=;
	b=WKP9iCOdMu0oAovYOA6R6D3LA3kUFgXhRwl57ff/nF2DJ3jO/RdXOcrf9v6u1JwreLaw
	 MFgATXy0sQ1nAG6Ir0aYvdxPyphiueC+iVGoOcJwJ3t8hyoEM2M77lqrjfbpL4aC6LzUA
	 kFgPSHOVKIrPJzEjMBccXI9w7i+qAhGOOnevGME1ZuW/yII9BO4x3VvjjcxUsQgUyWtAT
	 UDFTt2qGZZbFRAxHqwrsQSu2E+lakRyI2ndYkCmIE8u1GKPlVSm2NxqkyCNsa/UYTSJB0
	 oI/vpGu0u1LzD4Y0WPBqj2xmBAI2mk36M6QKU5L66J+0WB1OAs0gF9PnxBeN+9c+QHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aSVdDaNK;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4787F606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 00:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4787F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aSVdDaNK
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58891a2cee5so1381510b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 16:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985048; x=1798589848; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ahutdwFFX9YPpPjDONiK4AYs9xkoZI5RIlt2sFp0lHw=;
        b=aSVdDaNKnYSCqai/zP398JTJk7npTQVwC59/DqNZu30EtIIEz1DFV9a9oLEM3XLiUd
         L7361X6j+onkrZnjX64Rk9oIPxkBPS7OxL/tPlxBXXEUcP/G7V4iRTDSpx/MHHI+v7mN
         mEY6LavC2rFLMSaOi3UGKXTDAC0jgprRIDGt24flyYWChb2y42YNZs9AiCnO/cduFdfv
         kaOEbuueTfH/Wq7CjSXybAG6g9TPd8CN8G3/LeR2I29DDUyV/Re0/KUWQktHxURtJgEm
         7c/9p1x8mQ8MxHmBjuY7KB26WgezvRFgrGLCDZYWl3LQWhr3nlb3OZImHF3Dz5ENhx6t
         JzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985048; x=1798589848;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahutdwFFX9YPpPjDONiK4AYs9xkoZI5RIlt2sFp0lHw=;
        b=H9WZyEE4QszF6OLS1YssAkvNsyyuVEF2A/0bSNSod0OTUFzEwUl1Lx3AgdcQJgTMso
         CrcmjCf4TtgQfsC4zSHMZ/i2lcTZR4hRmnQtVjNZzxNU07ypUegvhVdpuZAbp/NoMM0X
         VCCFGf512zbXSU3q+CTRIb3EZ8ob7AB3AFOWT0oKU5h51SewqmapfGGXh3XjsIB2r+WY
         e3Z9Misq4XoaqbLp4NtKKmZOOu/PeTORrOIjoMUQZ3WAEqM1azwA3IwgzydyrR0qJR0r
         rqzzQcTOPB8VrsSFEHb/gAdCsysKHFreImeXrjyeRrk41WF6sltUAddadKcDuJLd0doo
         kVfA==
X-Gm-Message-State: AB4q+uH7wvvCoWidd+KDxdzLZTHY/2xd7PXcxTlBiPQebOJh+ww3YYyJ
	v8qofT5ZUd3Da5/P3dHUBp9lq23e2ZuZfjXMLO7/N45IkzVH8fdadKFL3UMJ22R5kSONPZHT+8m
	e6I8Vxt2vpoLJ5yIxqUyBc5sSTIe+wuHgFjLtIDSsoo2jAJdVzpAV8BMhcktfTbMODE7GK9rhno
	4A3Z60jbNqLnZ7MeIeC56qm9aUjqSiFuAQERzEE5I9PPn4sGGP+cDud5V+uiZqPjVJIwdkLQhK
X-Received: from iobmr22-n1.prod.google.com ([2002:a05:6602:a556:10b0:9c4:2037:88e2])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c2cc:b0:4d6:90d3:e183 with SMTP id 5614622812f47-5899d3b2341mr3051805b6e.44.1797985047858;
 Tue, 22 Dec 2026 16:17:27 -0800 (PST)
Date: Wed, 23 Dec 2026 00:17:26 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223001726.3714481-1-zhenwenliang@google.com>
Subject: [PATCH] usb: gadget: f_sourcesink: fix descriptor leak on unbind
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron <nkapron@google.com>
Content-Type: text/plain; charset="UTF-8"

sourcesink_bind() allocates descriptor copies through
usb_assign_descriptors(), but f_sourcesink has no unbind callback, so
they are only freed in sourcesink_free_func(). Every bind/unbind cycle
of the gadget, for example by writing the UDC attribute of a configfs
gadget, leaks the previous set (a few small allocations per cycle).

Free the descriptors in a new sourcesink_unbind() callback, as commit
3b6b2bb5170c ("usb: gadget: f_loopback: fix descriptor leak on unbind")
did for f_loopback, and drop the now redundant call in
sourcesink_free_func().

Reproduced on next-20261210 with kmemleak and dummy_hcd: 25 bind/unbind
cycles of a configfs SourceSink gadget gave 53 leak reports through
sourcesink_bind(); with this patch there are none, and loading and
unloading g_zero, which also uses source/sink, stays clean.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: cf9a08ae5aec ("usb: gadget: convert source sink and loopback to new function interface")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/gadget/function/f_sourcesink.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_sourcesink.c b/drivers/usb/gadget/function/f_sourcesink.c
index e9aa553f2525..1903de1b3f7a 100644
--- a/drivers/usb/gadget/function/f_sourcesink.c
+++ b/drivers/usb/gadget/function/f_sourcesink.c
@@ -450,6 +450,12 @@ no_iso:
 	return 0;
 }
 
+static void sourcesink_unbind(struct usb_configuration *c,
+			      struct usb_function *f)
+{
+	usb_free_all_descriptors(f);
+}
+
 static void
 sourcesink_free_func(struct usb_function *f)
 {
@@ -461,7 +467,6 @@ sourcesink_free_func(struct usb_function *f)
 	opts->refcnt--;
 	mutex_unlock(&opts->lock);
 
-	usb_free_all_descriptors(f);
 	kfree(func_to_ss(f));
 }
 
@@ -866,6 +871,7 @@ static struct usb_function *source_sink_alloc_func(
 
 	ss->function.name = "source/sink";
 	ss->function.bind = sourcesink_bind;
+	ss->function.unbind = sourcesink_unbind;
 	ss->function.set_alt = sourcesink_set_alt;
 	ss->function.get_alt = sourcesink_get_alt;
 	ss->function.disable = sourcesink_disable;
-- 
2.98.0.rc2.307.g244b56dba8-goog

