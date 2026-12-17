Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489939;
	b=uLwuF1ilGh+vaE4nuNFlSOXFhIlEBNquhIh0tCIyZgMi0jMfjVcwAlX7SX62nc6Aq5Ik
	 DY3j0qINHRhojjSEJpqS3br0Qhi6jM4QHr/fUkraG9ON85JMAmiznd2qRCeLdJy/ki7vf
	 xhDzY4PaHl5UFrTm8cqiTw+ibSTesvbQEtTdQ82+xPLsP9tVfmKtHA+4TMyJg10jypCQF
	 F1s0p8ZPt56ZK3kCr+4R64PSXCGsLrvKzoaaezuxKVSyKdCzRjZR7MgHC5b861qIkXSIP
	 NNnaouX/IyX2MEajuIIQxav/71u+aPs/LXdPpxcqUjB7XRV0+CfRUHdgtgNu6ZPjKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
	b=HsIVP4XuaKxDBw17h5fbVTTCWhf/BoL/4ol93upHe/qqEwgMRt3NQTKMZSKU5OaUMr3M
	 eHpWzPEKfXyXk4UqFCRvgpOIYH7K3oJFcJ8nHrGRR4vM8SWaJZVDtbIC0dPuTkQ9l36XB
	 fAOf/fhn1V6iSBuzfZZkMx9pcGBFQwsJYs99osJ9cDxQtfJN6B50AE8zEzgFFjiUIAhjy
	 Al4b9IMOn3o3ZqMNizF6Kv+NHTovC48qcroMkpWoUXxtdLO+8CbmCUTU+WFjfgEFsICgD
	 qylfNPx28WM2zqk+J9LSwGjRemd4SRkOgmANqhKX123K3BvUVrKjdLv0oq7IEirDV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5O6qwnU;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F7B606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5O6qwnU
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0803169eso51201785a.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489938; x=1798094738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
        b=m5O6qwnU7BF06ogP7Ysle5HDqJMYbSNnqvl0TDgpqU18M/LmJiqkQnv1pOVH6SEKVf
         iC+Lpow6YkGdsVwj9qr1VlLzVVBulKr6Ypo98dcC4LyKq5/aSH8dXnYUUFqeuDoQ5hLT
         UAv2KrdUNrPWDsFbqSbODOV9EhX+YddDAsXsRnQfSnOJQ/Psr154nbqDSQvrKzjwTZx3
         P8SN1uSQ35vF6sq+nMDbrZ/ZQnmsu1nNTMJO1lkZYzn8NDnR1V29mg7yhNr14OPQXNju
         spUPp+Yyi2NqOYdG1hxxcYVux4RjkZP3B9PfXBhZrMbFVg0EaGHrSMKqypeVRcotXOh5
         FMyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489938; x=1798094738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
        b=GhBDwoD58mtWbR3g5LAmvIV3C9Fd3RppO/AjGCXyI7IrAv4pl8+wNsVocZTd9pTlzh
         Z2MzqhAe5qVXxBLQlt2d7PfsUMnXZgrYgBi4xtc5rqZEKZj6nwCsrBPsZfVcp7kgOHcn
         Pf1O15VSRLvyETz68ePcmuODzqAq7xWTCik6Fw2pkSzcP+5QfkpkdcF9q1gnHKh9s0mE
         Merh6/CtO8GTOyS3bxujWC5vpsBPQFuTq2xYsIxxG3Nb733T8KVhghqtMq9dq46YECTf
         PUqWdHDYaFuMVOtV6w/+DF0d2xH0QpsFA373D0YjIlscgaRhcVVwnrL85uRnGxy7M4+t
         NDOA==
X-Forwarded-Encrypted: i=1; AL+hErH+qL7O6QqV0PAe0wHe6hL1NWtEmSe8Ok7I2bTAvTyHK2OZggjM3J/RumAfaoxpdyeTHFmo2p0jJvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2Y/S7vdjiCGgMQMKZ5DAtXIcraTLwz8L5qpJ+SrqNf0MkypM4
	hRRT6D8c+G5yLgh6oi8h0OiWN075xSFiWlwORqLtzps5hP4g+IVaZJ87
X-Gm-Gg: AZFdTZebk3ZD/vF8I0GA/KGo3yqE/ikJT3gDDHM4Qf9xlzV96Z/CZiBEWdWG3rw7D1k
	Rt3RNv88b+c0RfyPkO9v5u/jdA6tKi7DLwaSVTDC2a2dbYhQBw8BzYB9LOOjpC+Pkjl/QX9cDpx
	5Y5CX9AAhi7Q2+xcgUtuebpk84M+t75KqRGnUSkVufmmwNbV5VhRru3ve67+zaMQbE1CLOK8352
	r45YZBol8gusWUVQRkd1lDssCBtEcUPrJgL0SNkgEdY210ixPtm3zhgTt9jXeNvsN2lffz9hBdE
	AD9/N7JF1cLkLxQQEL0Fmd/TSe2VUM3MjQxxtUDG+6+JwiMvmupcmZOWDVJhktWouS9hYq0LRCA
	KMBdXYvahOev5SBtScUspDN8Ha5e2OxxVuqJa+GnXJdmt09CJ/OWNptzPyMwhnCwGJ5vTL1PJrb
	MoPD4KREW8frF1akTU4TtWczVC0XpmDHyyQMbq/Iw7+cJ4Kvh2Q5F56fC5i3H1gHn1EddCS801m
	3uyDGJC5nHRTovuQI9R8DavIEOL+q6mqcGdeyyI3vaDSvQkY83M+GKgediHpP9UAr6UdAOktYNx
	+f/qkgoqn+R4RyaRN89l2fuzSsY3F+YPJXfc6cawMaesQMiSzhVTdj9HWhwkmlXMhdCLtfChiNk
	ovlu0tiU=
X-Received: by 2002:a05:620a:6:b0:94c:901c:85cb with SMTP id af79cd13be357-94f10f5765amr104149785a.17.1797489937994;
        Wed, 16 Dec 2026 22:45:37 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94eca22d545sm105947385a.9.2026.12.16.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:37 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 11:45:31 +0500
Message-ID: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A Xiaomi Pad 6 can wait for VBUS instead of powering a USB-C hub. On
the PM8150B, all eight zero reads of SNK_STATUS came after CC_ATTACHED
was set but before debounce completed. The upstream driver interprets
zero as default Rp and reports a source to TCPM.

Report both CC pins open until TYPEC_DEBOUNCE_DONE is set. The tablet
powered the hub on all four attempts, and all 18 SNK_STATUS reads with
the powered HDMI hub showed a valid Rp.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
I also tested this change on top of the four Hard Reset and wakeup
patches. Without it, TCPM waited for VBUS in SNK_DEBOUNCED even
after I unplugged the unpowered hub and reconnected it the other
way up. I had to reboot.

With this change the tablet powered the hub and switched from source
to sink and back as I connected and removed the charger. USB devices
came back after the swap. The display still needed a modeset.
Five suspend cycles passed, and a sink-initiated PD Hard Reset on
resume completed without a false detach.

The first trace used a diagnostic build that treated zero as open.
MISC_STATUS was 0x81 five times and 0x83 three times just before
the zero reads. With the debounce check I still saw 0x81 30 times
but no zero reads of SNK_STATUS. With external power and HDMI,
MISC_STATUS was 0xa9 before each read (9 x 0x02, 5 x 0x04, 4 x 0x08).

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..8709c20a18ab 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -385,7 +385,8 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
-	if (!attached)
+	/* The PMIC can report attachment before CC status is valid. */
+	if (!attached || !(misc & TYPEC_DEBOUNCE_DONE))
 		goto done;
 
 	if (misc & SNK_SRC_MODE) {
