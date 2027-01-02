Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872801;
	b=qFnI8yoTvcnDc7hb2F0AsBB4yuwc6lETx87TkGcjZhjjDOdGLcZ7AFIUIynu4EOq7hMI
	 p+2+Qz8xYIrIYISk02e6LZSsHxlSCC2xZ0idZCrt8OmC0CnD2ohJfIE/gPJEXkmb/GZUD
	 EAaTQ2VbMrQI8e4SLumtD7maFqMTcHKi5clI/mMibEp6Lt82KR5H6sbe7abI+rA9DRbdA
	 lAQ+zXezFicH/SLwb9MbZ5seaUGrbfWVY/ZLlaO7AlqgiwgRYFb2+SSbviCgcoDBjoZ2Z
	 wJBWsY0EmAlweimubKCgP1ofMjMq0KCKTAccAXwJLvcrlPYjZ4ykGXBZDiJMatZw5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/eBb6I60lB1/Lj9Tweum1dqFLcRJjA7AazvpACMcxZ8=;
	b=BScmUJsyuU7ECphfznErpXhHvfWldUFJS/mqZnEGmboEwZcSRs3xtncJicKDbARBmkzn
	 8cRA+dCr4ywJoPjylzFBRgxCuuUqoJjdo5aV4Hl2DnY9+fspidBDfth1hsFdu+ra3dkdv
	 yDYl9doox8sYA2Vu73FX+msfLr09xSm8GkZgDpFrtaNHdzpZDjn4Zlpa+gDVgBDyY/oMS
	 ur3xBfyE5gqj8v0/BfC/N1HnXWYjSn/D3idT18DaAw/B1Z4MewqeMFztegrgbnefyVIWv
	 X8rrOVD1Hx+T76NHu3E0xyVBy+obM6/yiE06KKwDf+15PyC/i9LR7UNJUczcA/C6teA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--hsyoo.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="pOWVi/pQ";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFF9606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 06:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--hsyoo.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pOWVi/pQ
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38acecf9349so4760935eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 22:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798872800; x=1799477600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eBb6I60lB1/Lj9Tweum1dqFLcRJjA7AazvpACMcxZ8=;
        b=pOWVi/pQ12hQeU1p9eLW+mGli+qEeq3tcoXfm3gDqWnORhPLETV+F4mbrySAmt/p8P
         wkKRSXYbVIj/GL2XM9RcGTPAPTHJZ+WlkZrNubYLovlmgju33p6X0UsBICm3qgjE/M2w
         xFNKbJfQX+TAjYWJJZ5bxpzk6KX6QRYgpb9g9EUY2H0Wsihto6mjMyGW6lix0ju4J4Gp
         9KaZdzlaP5OTvKqLZV1lIGd5EWwWqNJJM17eJb6HOi/B2wjN6oSMlgaxHdr3p8jn/7mM
         cmYdmVTxVhCT9vIDhcCLcal8ELLweynZYKDC5K+1xiS7wJQd3NtVCKwNI4VfVAiiThLN
         6SiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872800; x=1799477600;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eBb6I60lB1/Lj9Tweum1dqFLcRJjA7AazvpACMcxZ8=;
        b=byHg+59WeGH6MAxATJTXz0C3mlHxMf0GEUTttDWXQclkLzz9hmTSyP2FHdaNtAvkbV
         pwj33rtJmxkJqPFhSZUCl0APPTvENMKbhHDbySz4UQu4RQNdz7pOroe7wsP3bbrvZVJJ
         WbQuUHBD5sHpkaRcrJWihH6/fJhmIPfYV2c5g3TEa3jtz70pHnGEzt9GbGpdMqkRzh47
         w0RhVdP1onuo3sThelCO38OFEXsk9/JvpL/sBXiM6UMZ7nVvWCfWvIAGfKIeGbWOOqrF
         EPeP6Ugf1PzNanZd/P5pP47qJ31lOpghhLOGPCZafTu0qabPEGhcWU39MIhq3F2nNvJs
         tYrg==
X-Forwarded-Encrypted: i=1; AL+hErFTSt5rujqEzkppbne5Vv+LCj9FWBRXMYYSfh8XbHC/FmLis4Oja7vLYi5TFjBGFyrIg5AWFZusJYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+lW9kpaua6n5fLznRGiefQGqubG84B0b/YfGZrJoPJ160PWAU
	TlfJD3p7Hcot0ayBZ7gkR6ipAmzlagUVmvZ+wPT7HdsbIJP2Oo1Ym0wgeH5QnkdoUB68FOmYGq4
	7TQ==
X-Received: from dybrt1.prod.google.com ([2002:a05:7301:4701:b0:38a:4753:749d])
 (user=hsyoo job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:bb04:b0:376:6530:248f
 with SMTP id 5a478bee46e88-38b278d5298mr49295836eec.24.1798872799386; Fri, 01
 Jan 2027 22:53:19 -0800 (PST)
Date: Sat, 02 Jan 2027 06:53:02 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <20270102065302.2312475-1-hsyoo@google.com>
Subject: [PATCH] usb: typec: ucsi: Set orientation before partner change
From: Hyunsoo Yoo <hsyoo@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
	Hyunsoo Yoo <hsyoo@google.com>
Content-Type: text/plain; charset="UTF-8"

In ucsi_handle_connector_change(), ucsi_partner_change() currently runs
before ucsi_orientation(). ucsi_partner_change() notifies the USB role
switch via usb_role_switch_set_role(), allowing the USB controller to
power on its PHY and start link training immediately.

When ucsi_orientation() runs afterward, orientation switches such as
qmp_combo_typec_switch_set() in phy-qcom-qmp-combo.c see an already
initialized PHY and have to power it down and re-initialize it while the
controller is actively training the SuperSpeed link, which can cause
enumeration timeouts (-71) and fallback to High-Speed.

Call ucsi_orientation() before ucsi_partner_change() on
UCSI_CONSTAT_CONNECT_CHANGE so the Type-C orientation switch is
configured before the USB controller is notified of the role change,
matching the initialization order already used in ucsi_register_port().

The race analysis and changelog were assisted by Google Gemini; the fix
was verified with USB-C SuperSpeed hot-plug and flip tests on hardware.

Fixes: 18514fd70ea4 ("usb: typec: ucsi: Add support for orientation")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunsoo Yoo <hsyoo@google.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..c7fcab3e9a98 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1516,8 +1516,8 @@ static void ucsi_handle_connector_change(struct work_struct *work)
 	if (change & UCSI_CONSTAT_CONNECT_CHANGE) {
 		typec_set_pwr_role(con->port, role);
 		ucsi_port_psy_changed(con);
-		ucsi_partner_change(con);
 		ucsi_orientation(con);
+		ucsi_partner_change(con);
 
 		if (UCSI_CONSTAT(con, CONNECTED)) {
 			ucsi_register_partner(con);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0.rc2.307.g244b56dba8-goog

