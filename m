Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980020;
	b=h4/wTpwFLPZo+vAo2fNWSihJAUooG2sNh285m+ymf1LhM0MBWTvVlrKNpfwfjF9EMcAu
	 aAStoHmgRhEVEaqshoe48d6jEL4zQ1TxzDvEG0dWkez/Dhz+HZWf6/pWdqsAatRTczx6j
	 ahK6oJkOXdvFHdRBt7IkRAo6jyc78Kl6LbetR4TKhOZNioTdDQZy6y5ceCQ++ZNOVU1kl
	 g97tbMTY/8rT3looYNOStSuCeMrP1BX7d/3Z/6nrNelUrYQZYatVMldaeHnU8ki7313Si
	 ypDFZ+H+/XA9J1eukvVH5KBtsDQemUnCucwoo3QEKoUR+zHiz8pV8ELlGfV8+yAIJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
	b=eK/MK37QnK/ByaOXOL6ong38hOJxEIfnC7Ur3gaB1M9/wuhayUbznpM+UOBVvPfnH7LE
	 T9Ze5R/9ZoM6DrrU1VlS/85k77QyGxb46w9ILZfXE9qPLeNU8Ymw/r8mwpQ8L/Xk2dNsA
	 WkKGWsygtHB0xFzWHkjMxJLKMwmOPtVgVTRMwEuuWDOKV85qGHavFFSlX+HZ4LeKERhsd
	 SR6DksepoCNrOvb44Za5rXQ7CQm31tOjiY/Q0y2pXXKpsWGsw0K9KvCauffZPqS6eE1WW
	 0gS5wrGj4+M3fMP9+qrPW5Rb2MFqYzi7lJlXcR43A8LG0OzSNCMDI6dCsgwKGXzdLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM4rDtJM;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B3F606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DM4rDtJM
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso574684a12.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980019; x=1797584819; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
        b=DM4rDtJMrS62y2B3x4arb7YV0itg4kzbiZhWtwcLfOQXYBaOUuAtXxb2MYNL69jxFg
         9JiiThd3hvzOQ6hv3cfCiLY9vnsZ68mn1S0qvN1G8b1lTvLZJ3ZHLB+hRJzt7Zi5ySG4
         7Hjs4IKt41a+ogXLcc2K7U/WcILc7tJM4LAsoALQ6yllqXHdv0JInrk2UA3SWzY5CIfi
         BObkpK9CZsuQj0v/flFo6mJeQTtpM6H9UtNqDaNfGkpywAFl/hAfnqM/Z91yxAikQ+gZ
         Q3expV1vnH51NpMgCjop6SQlPC3EJ0I5Ip62Pq3LRbp+S1Q9LI7CeUuFeNHXCT+FHLKG
         opZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980019; x=1797584819;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvbSG8ciTfuSSg83g5thIrrXeJHnl6W0+d+rCBXCXmM=;
        b=T0Q3cbt+Hj1mAxlbMdgWGcc7lCwDBDJVnYr6r+Ub2II86Q4etT4Euy0q5xb7MFPUNg
         6zNykj71GCz3zy2APMmAaCVzdB5VBTZL/h501hJOHypLdfpEX02hOK/pd5l/BdbouA5r
         PH0NTOVxXlYW9y6L3ldXyJqk0BJZg2ClOB4F9Ds7K+NRgn4mShWAI5u+6NUbSxngdire
         5fAmmoeTmmt62P/DMIa2tZGiPnSR77CnW6rlOG/dWIYGkHd+Y39ozjo6TC1FCEg0Fs9I
         1AoDN4C9UmiguBfQbcQTM7fb6vFJafiFr52o5bGMs0acQILY7N4moRacC2Sd1smd2v0z
         IDxw==
X-Forwarded-Encrypted: i=1; AL+hErGOwvP7r8DLGy3KS3Obd2MkrUaTPyrDJ11feG8GxaGwUmSc+ZmSWSwCFBrbuDfxTAO2BqP8dEPx/xI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEywTRD6chgcMBloHEsTbJju5xcaX9+B/NrpJFJqByOwadZxtaQ
	jNOkPXul60DI3efE6tu5BWoCr+11AMAlHS0LLYlNy8Q0ij+GIKp2mQFErzScg4/G
X-Gm-Gg: AZFdTZfdobSZg2cqwfbjUpoJEbYz78TN4NTzx+DDyYYAA/IDG1erS83qlRHTTAt6qnX
	SX7SBhHQyOofC2ujONHx534OiopVjiOM7hphovOh/vdOiqmGnnFLfliaHxav4p1//YEe0u9GJby
	D8X+K10XCC3sOwngpFtuXQ704L4ich88C8ejjVQU3j6QUTMbvawMys0G6pQwBSb+cMgw3UleB79
	CR6hLeeM27+21DWyr6kcQDyFQTyzpVrtDjaJhlg/L1LFPa8+siUym3MBfSycBHV7Lu7LAqCmaSc
	f/kWlRBUeSl6ieJEyKD5EWw2perzkbdK1xhSmAV+rcgfmspxqACDKLz8hDAfLY+WEBN/2XR3P/Y
	gIxq7dkWQDkCxEKza9AYI1M7Gl8W347OxxRxEnRtzJY0mRmxdlXs09+X6tata42DpQfAJq8lFHM
	DDTCRPYPgtVofDFYaByaYIIlq+ZYZsDmW37HhaHtMcL/Pc6cdLslcD1LwoZFgGU9kNuB1yk27bG
	O5GFnq+5rBOdJkIVl5zvt/V6F/iAa1KbnyMJEDFNefrhjPRf181QiMcBrR4EDGu29yNMMtJQ8W5
	UHsjB1l7P3hn7ji3m1ritgN4ZfKCFgjVd2nVfZ2nMq4Fm3x8zR4GpbnT5ZWU
X-Received: by 2002:a05:6402:2810:b0:6b6:e6a9:bf45 with SMTP id 4fb4d7f45d1cf-6c168d61b23mr1399183a12.5.1796980018839;
        Fri, 11 Dec 2026 01:06:58 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a3c9f8sm521199a12.28.2026.12.11.01.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:06:58 -0800 (PST)
Message-ID: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:55 +0000
Subject: [PATCH 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

On a Xiaomi Pad 6 (SM8250, PM8150B), when a USB PD source's first
Source_Capabilities are missed, the contract is never made: the port
stays at 5V until the cable is replugged. Three bugs in the recovery
path cause that. A fourth change keeps a charger plugged in during
suspend from going unnoticed.

1/4 The Type-C block leaves the sink state when VBUS drops, so to TCPM a
    Hard Reset looks like a detach, and it clears its Hard Reset counter.
    Set EXIT_SNK_BASED_ON_CC. This patch comes first, because with 2/4
    alone a source that answers the Hard Reset makes the port loop
    forever (seen: 47 VBUS cycles in about 70 s).
2/4 Hard Reset is sent with the Cable Reset frame type, so the source
    ignores it.
3/4 After such a Hard Reset the PD PHY receives nothing until it is
    reset. Reset it whenever TCPM enables RX, as the downstream driver
    does on every attach.
4/4 spmi-pmic-arb masks and clears non-wakeup interrupts across suspend,
    so an attach or detach during suspend is lost. Make the port wakeup
    capable (off by default), and resync CC and VBUS on resume.

Main reproducer: port wakeup disabled, charger plugged in during s2idle,
resume with the power key. With 4/4 only (that build also carried
Neil's v3, which does not touch this path), TCPM sees the attach. The
adapter stays silent, two "Hard Resets" go out, the adapter never cycles
VBUS, and the port stays at 5V. With 1-4, the first Hard Reset cycles
VBUS and the port is at 9V 1.65 s after resume. With wakeup enabled, the
plug wakes the system and gets 9V right away.

The series is independent of Neil's "qcom-pmic-typec fixes" v3, which
handles the charger-attached-at-boot case by detaching on probe. It
applies on its own and was also tested together with it.

Based on next-20261210. Tested on a 7.3.8 based kernel (with and without
Neil's v3) on a Xiaomi Pad 6, with an Apple 30W adapter (fixed PDOs
5/9/15/20V), both directly and through a USB-C hub with PD pass-through:
- boot with the adapter attached;
- replug while awake;
- hub attach and detach;
- plug during suspend, with wakeup enabled and with it disabled.

Not tested: the source role, and PD sources other than these two. A
source-initiated Hard Reset (the adapter timing out on a late Request)
happened once during testing and recovered to 9V.

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY when enabling RX
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 34 ++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  1 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 18 ++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 36 +++++++++++++++++--
 4 files changed, 84 insertions(+), 5 deletions(-)
