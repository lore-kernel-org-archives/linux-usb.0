Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582711;
	b=4A14TLOBdbfa2hAr71oPRZaM0+oZ0b0LQ06U4DZtDonSy/Sq1HfuIk382r8g7gCDX0ta
	 gB5hrCO0C3dadtCT9w5esRnZ/4sc0vNipQXHpckMk8wPWBtDgNX+Pvu+X/UKiNaGpBUzE
	 AAG/izDRV7kpJfiCd8AirKMoI2aF+IENMhpXV0Em/0vmMacsrTv61JvTbVBOyEqYuDJli
	 bqkCoaifgjholatfsB9rZ+s4KUWeJsXcGzoU0JQO+eEL2yO/AipWH+Ceo6U8pN8l30F8X
	 sr23aSDVk9WfuH7wJjfszvnJ8q+g+UAP4uSXohoWRZr0fFbIGKWBTw9lh/gRp/1nbNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ldttIGI7Hfz2PRvaMkeq+nG16A3J0G57wwHEVTkQibY=;
	b=Ayv7+HS3JyLa97Gtzjc5L0dYPkQ/9m6ZnuNhLRRIWdgxj/oEswvwVuVgkWgLaZsasjRl
	 wCqbShAXMajYMwmlWNVvpCDTUpEFnNfoOih1IhuehdWqBVz8XJrJYIPuchCVkDtEKHvVb
	 t/MDiRnKozyPvkBG2Y9E/ICL+3FQO1k2BTtsggQ66Ob/A0TZF9hEXeLvR5n/3CwVx3UlN
	 y72+OipMqnyy977pYw/PqKbH4/+OgEkycJCrC3c6SVVOO5GSNMaiRFeCDrUiPAX8cJhzS
	 Go2KXqGxxsYYCw9r//yJcT45n3qEGSLlqD/XbaUvfNQVAmjT1EoL9b1KIOQX0DG5N9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01PPcLbN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C89C606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 08:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C89C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01PPcLbN
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71e0105c82aso901336eaf.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:31:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582710; cv=none;
        d=google.com; s=arc-20260327;
        b=e81JUmlNgiWVjp+AGZIGth0uuuq9eDKG0bJcSsAnxvUVq62dR6m3mWxy4u6zY/MoZh
         V7g00IWxbHbrCiMZPYkx4K3H+aiWD2JniASMHHFAtR44oIMgrRjLH5QOHv0EP4u4Uu4x
         QVUUfQSYbpWviSgXnIdrrwGETL3zeTBuyBrMQXhoWRRfKTm6KPQ1rvv+mi9VDTx00XZa
         SpGWISsIlGoOxUTzZFlvFV7DR7Ky7HF/GF2IKroaWdAynG8qn9Lte7r4zgJ6vN9yhaQG
         2BkDD74Cje6p0qCYJtLAUIkon/OOUfXeLtIKOMaeoR5T82RpTzVjTgB3RUaKUQX9o7ie
         vkzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ldttIGI7Hfz2PRvaMkeq+nG16A3J0G57wwHEVTkQibY=;
        fh=/mgF4EQVTiSqabD550d//y1/lJuIqydBuTG0JVzDcyY=;
        b=jII0spCOnw2+N0lh3ZjAt2elVaxnaNO4/B9VngS3ZSEJku9HdXYUq5pk1kmzUwoQ4S
         pvU9uONGmEnVKNLvkSkCBBj7R/tr0FxSZP3k2W6yuwvamsyNpRCj8u16Q1Vb2ET3a5Hf
         V0OlFhdaR7CDpjrPFV+9g18uP6Gwz1hh9mZ65Y1e/R3eMf2KEzIooRHZZOj26/EenPoO
         OCMd1Lq/o8IirSYALSyYUsV2wRpne5zgJN1jnDCXahnYoJ7IwbywGc7cuUfLB4OtpfTt
         Uk7jzJF7ZvxkNm6xMpRPpqyMQwqMbl+vN9rJcXqoRoFZb4iqpmyCcemwsetR+WsCX+ZG
         giDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582710; x=1798187510; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ldttIGI7Hfz2PRvaMkeq+nG16A3J0G57wwHEVTkQibY=;
        b=01PPcLbNNg0KLK8mkksmEX15jxkSmPfJSs6wKiNuZwoJwHREwB7DLAGurtLhUY29pw
         vFk+dYZce9K3U59RAxPvigusMrvHrv0DbRyEVWy+mXHxQqvvoWf6BeouI2pvmZUOtFFo
         crnu/EC6852Abzhtt4KKO6kvC0WaV73le8pptrMqWIxK1PONYTKKtrzHFFKmKVXlwjvJ
         /C8/4tYbNlYiusfB3Zn6Am49+hllbFMEyupVDNbLlWwKw5uKT1RXS5Ur1vawJYNxbvpQ
         +6ljyiwy1aaXLYYnByNNEHHySeBXZB/fPxXUiylRAGIDDfoO2rOIC/VhIaCH7W0mjsyL
         lE4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582710; x=1798187510;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldttIGI7Hfz2PRvaMkeq+nG16A3J0G57wwHEVTkQibY=;
        b=U+uPQ55GcqhB6lr/+87AF1Evqe1jMy8rFLAucNMFgmm7d4M8azawsiEO6OwukJnSBC
         0Nb7N6kr7gGiisDm7tXsVrtC5UruuuU0k7/jDSPWkHjju3MXQWkYyrD6KPv2Hh0ALB+J
         IKtt/PFBsulu4Ii92uUfWuFjBclAUsJQIhdnGsPi8CDNq6pYbMH6K4Bxp7fX/aLvMa+6
         LFMWNpDuNBA92i3Kc0JQjgrHEF3RHTZzDbbJSMWVSWWI7dSAiWpU7bPWNbrfE/L98/14
         e8bP7debrgzubn0a6Rc4NJYMPL8UKCGLFQs4/Oeh2nLAuLY723tlONGCN9pABaLjpzY+
         XSyg==
X-Gm-Message-State: AB4q+uGuvccefZ34y9m5L0qf9nmENritrcw89JNHbvPXKuLGdp6UWz1O
	4Ly8Za9CqLLHHZIjhFBOjVbFDb2tWEsPoL5C99UXseHsiW6c/YhUHGyRjnDq56f/yLr+l3yih1X
	w59HLivgU/oAHwmrx+yaDH3yjengqGVFQa4xZOkE=
X-Gm-Gg: AZFdTZeDdtcVQg3nkIQ3FFjAmIBMCfKtU0Qsuzuw3H0RngqHgBHiR9wvuCh3cQAKHtr
	AGrxp6iG4UPxrB7+A1JPkWZjtJEJRrXzgqOD2W4fh0HCy2sZphI8xYyUVLfqhbnMG+8rZSNAN0V
	HoOEVcl6l423yJMmzDNdjtuEPi44fYuQOECbrTSN26TKHOoGn1hJK7HBuPmzwoy3J485D6z9I3o
	OKaEjkJaGGGjqWmgsMVlCh0Zhqcs/Gi/Fysjbmn6+re9SLYMAY97toYf0BmDQ4PSotfatOnoAlO
	mGdw/a3D0bkAMorQa+YdG7TiH11LK/+lTnzAo0kFmPyZ9LNP3Yb17KfGtiitgjtwG6jPmuOxk6G
	tkE30hCqtZ0Eg77vOSFbEpDO7MbazWrYeP6jrtwUiSmv0xiCABPU/SLeam9qhjVFKdCO+YGvoBb
	lJLzhI/EtNRgzMJFDJk3bkFU+XH0KLeT65BTUj/UVug25vYnqS0OVA2zkIcd7gt0Fv6e5N5xzYY
	lUE9OoaR33k9//2XsTgRuRvCBfW
X-Received: by 2002:a05:6820:4dca:b0:714:b1a7:fc04 with SMTP id
 006d021491bc7-725dbd99f8cmr3235340eaf.86.1797582710308; Fri, 18 Dec 2026
 00:31:50 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?SOG6o2kgVHLhu4tuaCBOZ+G7jWM=?= <ngochai.t219@gmail.com>
Date: Fri, 18 Dec 2026 15:31:39 +0700
X-Gm-Features: Aa3M54rjEjz7znPLHnoJA2iRmCcMWb3CjUPtpgx-PjufXGdK0pAya0cq0n2F1tQ
Message-ID: <CACJFGU2wbrqyHwPyO63UOrwYTjmR4itQr=pXzpGStu2qmGQvgw@mail.gmail.com>
Subject: [BUG] usb: typec: ucsi: missing and malformed partner source PDOs on
 Lenovo 83K9 (QACN32WW)
To: linux-usb@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Dear Linux USB Type-C/UCSI maintainers,

I am reporting a reproducible UCSI power-supply reporting issue
on a Lenovo laptop. USB-C charging works, but the unmodified
Fedora driver reports inconsistent USB PD contract information.

I would appreciate your guidance on whether this requires a
platform-specific quirk or a transport/firmware fix.

1. SYSTEM INFORMATION

Manufacturer: Lenovo
Model: XiaoXin 14c AHP10 (China-market)
Machine type: 83K9
Board: LNVNB161216
CPU: AMD Ryzen 7 8745HS
BIOS: QACN32WW (2026-09-24)
Distribution: Fedora 45
Kernel: 7.3.9-300.fc45.x86_64
UCSI driver: ucsi_acpi
ACPI device: USBC000:00
UCSI version: 1.0.0
USB PD revision: 3.0
Charger: Lenovo ThinkPlus 65 W USB-C PD

The UCSI interface version was confirmed through an instrumented
diagnostic build.

2. BASELINE BEHAVIOR

With the original Fedora kernel and firmware DSDT, connecting
the USB-C charger produces the following sysfs values:

online=1
voltage_now=0
voltage_max=5000000
current_now=3250000
current_max=3000000

Values are expressed in microvolts and microamps.

Both local and partner source capabilities expose only one
fixed-supply PDO: 5 V / 3 A.

However, the battery was observed charging at approximately
35.1 W in an earlier snapshot.

Therefore, the confirmed issue concerns incorrect power
reporting, rather than a demonstrated failure to charge.

3. RAW UCSI DIAGNOSTICS

GET_CONNECTOR_STATUS returned the following RDO:

0x53851545

This indicates PDO index 5 and an operating current of 3.25 A.

Requesting multiple PDOs at offset zero returned the same
low 32-bit value for requests of one through four PDOs.

The batch CCI response length was not captured.

Individual GET_PDOS requests produced the following repeated
results:

PDO 1: 0x0a01912c - 5 V, 3.00 A
PDO 2: 0x0003c12c - 12 V, 3.00 A
PDO 3: 0x01200001 - 0 V, 0.01 A
PDO 4: 0x01300300 - 0 V, 7.68 A
PDO 5: 0x00064145 - 20 V, 3.25 A
PDO 6: 0x00000000
PDO 7: 0x00000000

A kretprobe on ucsi_send_command() confirmed:

PDO 1-5: return length = 4 bytes
PDO 6-7: return length = 0 bytes

PDOs 3 and 4 decode to implausible fixed-supply values.
Different malformed values were also observed in earlier tests.

Only the returned bytes are interpreted here, rather than
trailing contents of the debug response buffer.

PDO 5 is consistent with the selected RDO and a nominal
20 V / 3.25 A USB PD contract.

4. DIAGNOSTIC COMMANDS

Debugfs interface:

/sys/kernel/debug/usb/ucsi/USBC000:00/

Individual partner source PDO commands:

0x400810010
0x401810010
0x402810010
0x403810010
0x404810010
0x405810010
0x406810010

GET_CONNECTOR_STATUS:

0x10012

The original ucsi_get_pdos() implementation requests up to
four PDOs per command.

These observations suggest a possible problem involving PDO
count/offset handling or MESSAGE_IN/CCI processing.

However, the available evidence does not establish whether
the root cause is in the platform firmware, ACPI transport,
or Linux UCSI driver.

Direct UCSI telemetry reports zero voltage and current.
I do not consider this a separate confirmed defect, because
the relevant driver code requires UCSI >= 2.1 and the
power-reading-ready flag, while this platform reports UCSI 1.0.

5. EXPERIMENTAL WORKAROUND

A locally built diagnostic typec_ucsi module was tested.

The first approach requested individual partner source PDOs.
This restored reporting of 20 V but exposed malformed
capability entries.

A later workaround was restricted to this platform and
BIOS version. It:

- Retrieves partner source PDOs individually.
- Preserves the original PDO indices.
- Validates returned data lengths.
- Validates the selected fixed PDO and RDO.
- Invalidates cached information following relevant connection,
  power-mode and role changes, and resume.
- Withholds untrustworthy partner source capability and
  voltage/current limit information.

Observed results:

online=1
voltage_now=20000000
current_now=3250000

The workaround was tested during:

- System boot.
- USB-C charger disconnection and reconnection.
- s2idle suspend and resume.
- Charger disconnection during suspend.

The driver reports zero when disconnected and may temporarily
return ENODATA during capability refresh.

The reported 20 V and 3.25 A represent the inferred PD
contract, not instantaneous electrical measurements.

The workaround does not modify USB PD requests or charging
policy. It is a diagnostic workaround, not a proposed
ready-to-merge kernel patch.

The custom module is unsigned and out-of-tree, producing
expected kernel taint. Original kernel files were retained.

6. SEPARATE ACPI FIRMWARE ISSUE

The original BIOS DSDT also produces the following error:

ACPI BIOS Error (bug): Could not resolve symbol
[\_SB.PCI0.LPC0.EC0._Q38.ACDC], AE_NOT_FOUND

ACPI Error: Aborting method \_SB.PCI0.LPC0.EC0._Q38
due to previous error (AE_NOT_FOUND)

DSDT inspection revealed unqualified ACDC references in
EC methods _Q38 and _Q80.

The _Q38 failure is confirmed by kernel logs.
The _Q80 issue is a static source-code finding only.

A temporary DSDT override changed both references to:

\_SB.ADP0.ACDC

This suppressed the observed ACPI error during testing.

However, the semantic correctness of this change has not
been fully established, since ACDC may represent cached
adapter state.

The UCSI workaround was also tested independently using
the original DSDT.

I intend to report the firmware-related findings separately
to Lenovo China.

7. REQUEST FOR GUIDANCE

Could you please advise:

- Whether this resembles a known UCSI 1.0 GET_PDOS
  compatibility problem.
- Whether a platform-specific quirk would be appropriate.
- What additional CCI or MESSAGE_IN traces would help
  distinguish a firmware defect from a host-driver issue.

I can provide sanitized logs, source-code differences,
ACPI excerpts and additional diagnostic results upon request.

Reproduction on a current unmodified upstream kernel remains
pending. No regression window has been established.

Testing with additional chargers and long-term testing also
remain pending.

Thank you for your time and for maintaining Linux USB
Type-C and UCSI support.

Best regards,
A Lenovo 83K9 Linux user
