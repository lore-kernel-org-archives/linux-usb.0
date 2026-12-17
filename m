Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528989;
	b=A8DYeR4VmLFWuhtwVRxph/KpFRAp5NPnDGmJ0T5jG1k0iQ2R5muksqHIlNi+yvklFBJU
	 SKcodNQD3FHXNJRqouZZknBnNeuaeuRFR7nqcxtHqrOrWWihxqBEJZ3pkE3r1BtSd46xG
	 Un/TtOeIm8cR7cY1QYQa8SUmMZ7IFiUFS8n2fgracOQo31lZ1To3C0sYhN9ctT0S4kTeU
	 8QtPewkesls0+9nkd9/V1LE+ckP8iT5naWUjJnj8nAqh+J3cwSXEDr6xzVWLZwODCyXBq
	 AHzBOk/SqroGUBfH3SexafM1lo12ojWvw3REM+7PvyIqWyQbSmHATDYvPWGO3Tl0olA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
	b=Rxv7UXUEy+5tb8NF3kbW/vf3vNp6gPqMFnk3GI/EHDmUf2MZSqGQswQYCZgwIu/fRy6W
	 tET+cr/UZrDd9CCjPrjSRxCL+BNwtDdvye4YZRqt7V+6Qq/l9lxvC2bxMxhJfO73wTV/e
	 l1gS7WfRxkJNZ8g/6p3izYD4dwiKlsC8Q2wUuDtqj6Y0ta1yiNQ9svwi7ZxfYOlQqdV/z
	 JSaiejie18NGQaokkravptJ573BqUiSh1+LHUJ/6Tp9ctvSdKqAnUzY9T4sTqCAxlVNh8
	 36OQX4hMek3lth7s+3DIzMyK/lBRRVVovl/d8YpP2nC7gcYn/O0iMCKPTbqLrRXO8nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG18vGVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F32606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F32606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EG18vGVN
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71ec031ae62so700627eaf.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:36:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528988; cv=none;
        d=google.com; s=arc-20260327;
        b=Zkg24Rov1qcIx2MMHbfe0sf6CmKRXx+HuSJ6c4hl+jqe3ENwcHuFgbg2chulorpseQ
         OHx7SSum4s12P08Tg0fQ8re7nmW5Qv07ZGc4ZlwVTqVJQeDpTLgbcUaXqx2cbwriLGjy
         5LdexDXrxLkP8ukN4fsxhgZVnUhh8dF1qK3FAvoqRQ/RmjkApdCAPH17kFo+aQC6GcXE
         Q2L9Pw73x7+UUGcGzmrHa3J2vjKfUfWXO22WTkMco2/FbBltNCiuT4dTdlNJaV+KoPaJ
         FMI8g6RiFxd73NdA+HNfB+CAjosVHeM2+jY/Nn66HozXHdY6sKIYGuQIy+qE/pVyCUVO
         KM+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        fh=SDH5koaFlI07y4N3mVlkrKGphBoOoUYmLfsdHYuf72o=;
        b=EWoL4L89D2IBsTQx48EOw9oYusaaOvx8tUZEEcBpk4WyQOfTAaKrNt5Xgh2S+X7inZ
         o7kSGMeEU6cNQiydBGBGKPCw3QqYllOaGdewqodkFlizkq/ddDBpwaUejeGOUeOF0ijp
         rFrzjhSYirBuFdOSureljS1YoMqdZVNi6SXWPEk9p7UrxL66ngG7K6oFL29fdEjHc/V4
         iHa27Fow8/kJb0HGNspCE5fGxsBg7mSkRYqwhGFUFluZ7+vMZokcCDtkTpKLDIAeBYGH
         WnYlDuIkukVKdfxZEXRE5ZhuaW5e0lPDGijpRR7QrVbL/jKwpMgTO0NaGMk+2s+T+8Rf
         XtpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528988; x=1798133788; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        b=EG18vGVNTUSf3Bt4GCG9QCs/cC95YeFiFPcKLS+p+Wqg5T8BgeZLEqNa1c/a1kDk4g
         bBIBkRz2F+O1RGd6PKO6w+rXkmFIDbWxLZH8X1pyWv9oqHGZgbu4+qehF9Sh0rWPI9Mh
         caK63eWdkiVhyJJCw7eyCWOPyRKxPZvq0bj+9yhCEJcC7rVz28Dkk/Q95vdR+1VT5BUH
         vfQQuj34fjSdD6XB2o7uotKeKUS1wu+ipguj1zh0dc/fxcOVXXz0+4Y3mxFUu8RKddOS
         yBefX5EJ7f7z+rhvFInn+6TsyeqWYcqjP49Fnhz4kVPZYGHEdZ5KZWQqc7Y76x3SYspQ
         /QXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528988; x=1798133788;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCSWviZxIqNEoZ3hYV5Dxt9ajSrz7GyFEhWKkf4dL18=;
        b=oxk0R3TzKTn+VJtAoFVlm7LlciPa9l08h6azeJFM4VHL+MN9chSFo5A6ZIonf0EEzd
         8FMs8+iHWo10BDREOwD/xjoZ6DlQaZSYf6R1/BUYWfoPMMMqGOWCyI5i2edqB4LzZboM
         WhZMBTapIBSOICg4uaqFURg9nC4Tuw8ErGktxJExHBsCc7PkoBa/MMqJz45ees+g6Y3p
         CLMMRMWKvcFesqDeYI3/21n/w2ca8RTrmvYnsrmFxHaERidN/LZGZAK2rUSqh7wJKCQS
         gKM0PiMf/FrnOqHeikpP6N10PKjcN/U8buaUFcMPb2GdVpUBkBfrvRiAUtiWlcaD9UnL
         ziIw==
X-Gm-Message-State: AB4q+uG4KDZwFGF81OV1250j6VnWO4NH8CevNCWPwViovclFFGBXdFAd
	Rvsa5p1ck6IOs8LoavDsu/sRhUsO8EZcpE5TrSDcUMPgjaDe3BVrLdFcmk3abYLDxphGoTbt8M5
	MzLUxgHH1Sd2+vSiJz93DXjnHIsV17kk=
X-Gm-Gg: AZFdTZdwyUpsiDBGqh/LvmuE7t4Tbzb3vkAz4TJ5my7l7wXqvY5pHl/4ZKMejIgBGGj
	jX7gEMbh7HIry9Zua5awrHjZkShofesE3lEbBZxqXfzhEPK6oT4eDxZSDjAtyUNFJxLxAsqKxdh
	DnyowJBXdQgXU4eEVRGlENvxVxJOvs16KvkcSjh3csCULEYLnEjOJ/046eZZYcSb4CBYvap6aGZ
	K1T6FCJMUK8gkTWk8mwXvsurVAWPIRTd/qswM1GYt/5tI8ko/yn+yO/e5wwIR1ODKiD0tfx47il
	FXQqwTuG0xxFjFTu/NJouMDO9X0rcdAYFZpFcmx5Rpbatt1+XHqjkuwkbwbbJyZFuUX/6JeFdMe
	MyFbuZ6+16/o5C7zRq+gT8BpjCq9JyTTbmVDLTYB61MQmadkquiV4U8YRemALoW0uOG2QAguQg2
	L11SWOCkmh1NhQBIf00DmCvdebORpxQNmSMjwVsP0EPejHUdjGjDEB+dfh2oPTEgCNFUBd6R4Or
	I2qc+aeEdVWdIuVfO71j2R77tQzkJO1sKQIsbORtT7K7DljNhP+uj8Uvkmj0AfWpWBEtScYh62z
	PQ==
X-Received: by 2002:a05:6820:2913:b0:71a:ee76:d7cf with SMTP id
 006d021491bc7-725d55312cemr1703844eaf.20.1797528988054; Thu, 17 Dec 2026
 09:36:28 -0800 (PST)
Received: from 1069041636629 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:36:27 -0800
From: matti.paksula@gmail.com
In-Reply-To: <ax_IN3a8rwffYnWP@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com> <ax_IN3a8rwffYnWP@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:36:27 -0800
X-Gm-Features: Aa3M54o4H1nK78jJKyDOEhDAMxJIQvhXww8mKw6fqVw2IftSfFUPO-QTXUf8g7E
Message-ID: <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com>
Subject: [PATCH v2] usb: typec: ucsi: Limit ucsi_run_command() return value to
 buffer size
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Matti Paksula <matti.paksula@gmail.com>

On a ThinkPad X1 Carbon Gen 14, the PPM reports 24 bytes in response to
UCSI_GET_PDOS even though ucsi_get_pdos() asks for four PDOs into a
16-byte buffer. Because ->read_message_in() only reads size bytes,
ucsi_run_command() ends up returning a length larger than the data
actually read into the caller's buffer.

ucsi_get_pdos() then counts six PDOs from the first request. If the
second request returns two more, con->num_pdos becomes 8 on the 7-entry
con->src_pdos array and the power supply driver reads past the end:

  UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:122:23
  index 7 is out of range for type 'u32 [7]'

ucsi_register_altmodes() trusts the return value the same way over its
2-entry alt array.

Limit the length returned by ucsi_run_command() to size when a buffer
was passed, and log a debug message when the CCI length is larger. Use
dev_dbg() rather than a warning because a longer reply is not always a
firmware bug: UCSI_GET_ERROR_STATUS returns 16 bytes while
ucsi_read_error() intentionally reads only the first 2.

Fixes: 1f4642b72be7 ("usb: typec: ucsi: Retrieve all the PDOs instead
of just the first 4")
Cc: stable@vger.kernel.org
Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
---
Changes in v2:
Use dev_dbg() in ucsi_run_command() when a reply is larger than the
buffer (since UCSI_GET_ERROR_STATUS legitimately returns 16 bytes into a
2-byte buffer), drop the unrelated psy.c check, name ucsi_run_command()
in the subject, and rewrite the commit message more plainly without the
incorrect EPR > 7 claim.

 drivers/usb/typec/ucsi/ucsi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216..430348caf 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -130,6 +130,7 @@ static int ucsi_run_command(struct ucsi *ucsi, u64
command, u32 *cci,
 			    void *data, size_t size, void *msg_out,
 			    size_t msg_out_size, bool conn_ack)
 {
+	size_t len;
 	int ret, err;

 	*cci = 0;
@@ -163,7 +164,18 @@ static int ucsi_run_command(struct ucsi *ucsi,
u64 command, u32 *cci,
 	if (ret)
 		return ret;

-	return err ?: UCSI_CCI_LENGTH(*cci);
+	if (err)
+		return err;
+
+	len = UCSI_CCI_LENGTH(*cci);
+	if (data && len > size) {
+		dev_dbg(ucsi->dev,
+			"Command 0x%02x returned %zu bytes, using %zu\n",
+			(unsigned int)UCSI_COMMAND(command), len, size);
+		return size;
+	}
+
+	return len;
 }

 static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
-- 
2.56.1
