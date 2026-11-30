Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046120;
	b=x2p0OQaZ3D05sz3javx4i8U9h4scLTc25epZLfBinza1MlplzmkmkesmenYlnM8jMKg8
	 i82s8QkKeXtPRXETfGq4r+YJ4Qwcy1nFaFzBdgN9IThwPB6YBMKmM0Zs2frVkW0HY99dF
	 Uc0Gw17SfY0d4mjeZa7oOX+GINg67r/iJtX9gvfXETAcIQpDTZbQINVDrxPI4bfTQrF8p
	 6DLDSfQLUy75NFm9J5b1OJcr94OKH7FU9hT08RirUoEQUPzN6cN11ZMjRdYcClTKSFVqN
	 Cq+RmVC6ztJlhksCLxvK8L3RHWfixfsMG/B+7k3c8MPd6MwenEl2/ScOuTjyr8NNCaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
	b=PQKSfWcA82z4M5YbmPIUEgxUc9jv4DLIuwFnSLk+nO/BWuKci3EAb29TPZKOBHEx+5IE
	 C76kf/SCzjmeUhfU2gq7oanvHa3U3pOp1IzqTTQxogEBON+owgUGiAol+VVQrCsNcy4q6
	 20FwUBxWdqvu+pi/mAAHkiMD8EYA3CnEx1mYgXXWXPPhV9A7EmjgzEZxe9Q98oReHaEDm
	 PO1amiA6+6b20OOyTInlhw1bJ38HYXoGbIkHhJ0RVDzOcmbI80TyWwxBJa1jT62igcrGR
	 89nmxgpKXxE7t2McOuAzHa2VG/KPD4Yqk+MkaVjIt6sekXTNsBcpWmEPNCSbDdTXV9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8706D606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8706D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTz8VYOG
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-716d052dc23so4984579eaf.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046119; cv=none;
        d=google.com; s=arc-20260327;
        b=UCvCAUOLCrPVPo5nyjJOoEgrY8+5HihQxDayTMlrsuRIT85qYtgMsdzGen1nJiglNE
         MGsl9uZ9piMZEu5Le4seJ3n1hLkXru/lcVAB2vrSaGInNG5QIlfaYpmHpbtLCDAPb8fV
         HUkV0M9p/LkiPvOs3sacIlnb0RLA0vaadcBUfvPx7dyi7PR3g9T10ZYDJgtvDmD84Ofz
         r1Ek5zBzpkyXR0ruxtvG9Wq7YaLebA32hoa6Qc98+O97qtLRBOZhKdl29EdBa8cr48gC
         rbDoax8o5pQ6P10Nt3QQRH/Cj5bOyiPC58mSeJYXNI2tup00ug3tlD/6z/+LtlkhOSku
         lrcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        fh=ZBiAy+JIZSX6M489/DF3Y0xSkKVrI1gjj8qsUzxXCxc=;
        b=OgfmRcghMslLZazfkE1Xg64hzOJkzTTpaRpHsxBafk5u+IR/FnG4HH34dBvrYUOV2j
         Jqs195gtCiMvjp7iFkzm39TwjK5FOU01Y7L3kmGTu2X8q1Yq/yc0apb8OswIVUCw+vU7
         QzCdmQ0heAWbIU06bgDrZERn31yQYXHKcu3rXRcUr7Y1l+oDP+vVt+QilMVzXXcwTL1a
         aPUjFcti1Go3/tBsTaT0e5T4A6F2JI1O5mXtlSSL4XQRYzWBgorHejqP+TcaRNnVBW1C
         sNhz87fLKWjwKirptlP60j8B/3SnB+Kap3k4PA9ddRAIMV/Jun7yCYr2wx1hsj0zssnx
         B6Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046119; x=1796650919; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=DTz8VYOGWeO/QWFHP9+8mwyiZocybRnd8aMLoPrf3HidkA3skNhnfmX+f5uJppfqrw
         4nc4WTLh4bmtvVjjdYVlbBLSHvoa4MQW+DgS362q1ueJnGbdeS7urC1rl1LB+UTPDtiA
         nvpJp5fHxWNTJEGYemB4u6XnxG72zULwuv1i4Cqe5P9mmrhjBQv3lV4RFlBp4lTlEOUV
         /ZBG14hX5NANEx5EJIRqc0Av9CrfTqL2u9joJ842vzylqPENM/5EBobuWabLFl4vxAdu
         +RAsD3cW80aChyK+va5d0joJyxHyU5/dk8cQrgQxxhmulH7vMEsdQx9fhNvEdDPoOwxv
         31vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046119; x=1796650919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JsOMKqBNNXpqIm1ubcMzLyf2vTF4n07eMweNBfHDf/4=;
        b=V31e7pas2iTihsE4BB6rg3m9ChCWVxT6SIn75fERAgR/sFqeiGeSQqvGNMUEVkBUkv
         4D0hnXyn6CNbyfO0xv/B92kG3Y6hEGwVQnVkcEWgW3No2LHFa2v4vV/lNcFAuaBEP5Sq
         U/D8URm9qsEIKkOWRG7II2RDv2kTR/xwld031JGKerlqjErxtLVr1Rqya+Ywhs6VaUEo
         QwGw3zpRblkQFPs5BMVKOkMM3DEo/Qe3hAnMpxONllBcgE+vMjR2rAFOjrSSAEGfmPuu
         X6lkIXvysmToSvcu4uctAyemCpGFHcd7Vt+6oIxVCOCRNKpMYu6cTZL7/yjcgvtM/DZX
         lvSw==
X-Gm-Message-State: APuU4Z9awKO1x6+yfft+GVEybAl2NPxG59KeuXmAxttN9rj4txsNW31e
	lBgbuatonW+VHFvxQlb78godnruzYrGT4p04DtaV1JpBkDGSkS9JXcA4wzm5mI4V8Q9aPDSQ0tv
	4MB3lw/hzsnnqRIwmi9zPCHuQm9HC+sQ=
X-Gm-Gg: AZFdTZcECyVT2vgUY83AVDsNRhmUKC1S+PX/9ubjqsQOSJ9fMqNOvWYl+rKm3A4qGiE
	UQKD9SBJayp7RAX9KtyC33nz+MMOgiYhJkaLiB38DZUC0x8NgRCyCWxu6gRH8pFgRNOCjn3Ojb6
	7g8TUJ4zIotsglkycExPGBLMlbxm3zce+6N9/4OAuLEtivn7ihUn51Y51/kCuSvBcu6tAIVAtCp
	iUeqHxwXNzJOcSSalhgMASqaaDua8CBSlqG7CizHS+fx8sRq87ehUC8qfxActYCrbfZd5o8Sjbs
	QjfN8anf8TQPtR7Bgp1WASqDyZqAJcj/pgpej9cfi+zJI8ob1tPyEv6gAvPmvFOzVSsuLvlpVA1
	xbj4I/v3IkInrrUC3Qo/W9auqj2gzcC+pHQt3PmS6Xk7IJaIJwHkBwdKkryLp78SPvw==
X-Received: by 2002:a05:6820:1628:b0:71b:5db3:f1ce with SMTP id
 006d021491bc7-71b5db3f416mr20191139eaf.67.1796046119351; Mon, 30 Nov 2026
 05:41:59 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 07:41:58 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
Date: Mon, 30 Nov 2026 07:41:58 -0600
X-Gm-Features: Aa3M54qy0O82WvEAo9YXa8CickOmmGjEjqZu_WKFIbAGUwrdVD739xvDd1fJo90
Message-ID: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
Subject: [PATCH v2 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Changes in v2:
- Add Cc: stable@vger.kernel.org to both patches, as requested by
  Heikki Krogerus. No code changes.


On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21)
and USB port updates (0x22) on the same threaded IRQ. The connector
callback currently waits up to two seconds for an event that this IRQ
thread would dispatch. Also, a failed port-register read is handled like
a valid empty mask and can generate a PAN acknowledgment.

Patch 1 validates the EC reply before selecting a port or sending an
acknowledgment. Patch 2 moves the missing-event recheck to per-connector
delayed work. A real USB update retires only the matching recheck. The
existing two-second interval and the first-set-bit policy for a real USB
event are preserved.

The IRQ wait and the mutable port-count bound were also raised in this
earlier review:
https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org

Testing was done against usb-next, building an arm64 Image and modules
at each commit. To exercise the firmware-facing behavior without moving
cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
right-port connector change and let the timeout expire: there should be
one D3 read and no D2 write. Next deliver a real 0x22 with update mask
02 and port data 04 00 09 19: the driver should process the right port
and request an ACK for port index 1. A valid zero mask on a real 0x22
retains the no-port ACK. These cases replay EC outputs on the host and
observe the resulting firmware inputs. They do not emulate the EC's
decision to generate a new interrupt.

The two patches use the existing EC API. The separate EC transport fix
is needed for the parent to report all short I2C transfers reliably.
This series does not add speculative firmware ACKs or change DP training.
The isolated series has been tested in host-side replay. System suspend
and resume on hardware remain unverified.

OpenAI Codex assisted with source inspection, the fixes, regression tests
and drafting this series.

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
 1 file changed, 85 insertions(+), 53 deletions(-)


base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
