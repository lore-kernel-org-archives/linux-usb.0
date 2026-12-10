Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901480;
	b=IwsqgFIQeV1ZhFDJRXLtSiDcMRnoF/OvDDqh7VkQNVfv7bzB4rxhnkZ4IEhm3qNlmegR
	 6J8DVMk8dDOzUn1fFsbSfpeFnQUQW5gDS4FPlPDueuZ1FImdn5iCg8rV6xS0U0Dv1gDRR
	 J3I/wU4qGUjCDgb1sb68f0G45durxkcSgfOaXfOiVyOOrytNhS4CxfQSI/yZ1bDEPDIC6
	 0Z/hhYKH3sL3Exetsf/FY334ROUFXsTDAB6iR925/tSCD0iD7+JhxRzk6heTM9iAekgGG
	 7A60M98Zc3AVtG3fvNvUzm7djGOMW6UIM2KJ5TyVbouiY3IvmRp/pCbYi3JLiTuUn/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
	b=1h8GNl7pE2GnRiMFwSGd/ErCKiqfingFWj9vVzwRvX/rZkou/sa8JVakUDihCbYlHPE4
	 XXbSSLPU3jmZ+EeBlglo2KBWEcsprpGf+/X/eOtHLkOQM8UZfbmSprWYoji/Q2x1e1yyZ
	 Aw/C35p/Yec/gGMDbagkewcldIikxcO05RvZQjY4LSUNXO3kw8lMeV3kUKGP/FqUkK/fV
	 +VoL5iHfWRHM4FQFy6YZYibO4ANTvy/5RZo//bWDuv6TJfyQITJublZHD2cqu8Q770ryc
	 rN5y75BMnz6KCK5hv45zXd7i7nwPfjeGFEafTh3JbrnhcgLZFX/DaNcKAmRVkpD0c/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCjUxKhB;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC19606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 11:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCjUxKhB
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bc083a5affso7752935e9.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901478; x=1797506278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=XCjUxKhBiEIaLlJDEu0G3XgeHSFs2BS78Eg0RDFKQzgtY0zAiJdkvgytNmujI4AC+n
         /ZNv+ye/BpXR9VU1vY2/+3JieqZcNC4R4zTiNTlikZLGZC/vNlKRgot74V/e2Qu8iUbN
         mpFmZ3cqA3twk1RTGhy+obad/mT+BSwyICpjZlMB790vbB1vFH8B4paOfCeMpkIhAF3Q
         6K7swqogoezBuZ/FWAdBYCvVTBFxw0x1BPokplLb7cmPvvaDkaGT8929vjVi5U/fdRmc
         wFosMqWfaH56HKUUGcwIhCgqX7ncbJpg2lL56WXs/Gi9gz/q/VUahqS2Wh4TmUXf/+Vv
         joag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901478; x=1797506278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=bCqrNHLhKjWgaTqB/pk9gg95FY3xB6M4hEQHvhueHvZmxmpgm+fUWLrMpUUvwqgmUx
         SZb1KxpyNyjepfhFX2ksfIVsvXB9M04Xb2qo3e7iOthz6n69KBKBIJkVl4ns/5zjkvuW
         TfT36V+6F4KRdxMfEW/iLLzaTD13TT4apHXLbgLJjHqz+q+rs20DtjjtSS5KSIw7TKds
         hfz/dZr6XvNnLvjQINnpw9THqEeaYhaV9CuxsKm1Zs7PWmSmb1OduAAc+e4hnKqBiGfB
         OI+NH18puw4SdCyCFeOvEtNi3OnkOYFMbVtGmu0i5PIyJSPBQJcITv9Da5LUHk5GhcPL
         fmaA==
X-Forwarded-Encrypted: i=1; AL+hErEPqxwcMqP/8r+MHDHojY+1bh7lupysa1e15YI84NtCUL62h2E9rbecsf5ObntrYJPWDbDBsye8SI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w/QT3u5+0Z/G7eFH/FOo9alIvnmSfdvKLCi5xLhsICOkhN0SZ
	hjLkrqSye+l0V0u8+/P6jVU0W2LOSwtPBE5kPQACj73JUq2OOHC6MmY=
X-Gm-Gg: AZFdTZcgnrTs80oidh2dSoijEv4lNFlTX4gh+ZVu5bQoZZS3BMcg6FEFSiQxTyZmQqD
	dhRc1rmp/M7IEzLReD51YWJf1t9DIBeqm4ZEWWAfy90LbPJRHPdaZiYIMjA3j0iu/uFJoNrJw8d
	2kzDvaORg3lDiJ7lwYJcHeYH0nrb+xmES20KsFQPgdQj/BfPfpl2dORcqjFz12V1rBObGVbV4zC
	aRzGzbZmrJyGeUJf0QivDnhpFM3Ukywps2bKZcmUX4QO4lS8FReJatXE7e94Ou8Hp03Ba0Pr1nM
	qO+uEtSwQXiO/QtIZFxnuvZLP79s9BopK9a6lpwRVg3x/lQilxHwiEhuM6ylY/iseWSfvEgjM7c
	76ufDSUeI/hLSpMJazpXH1TlGkC36Pp99pEkRTfLRmsOP6OF5TDfBLFHK42yl7wqQLCcyeOfyRq
	ZNVu3i9u9D48h5gU48294WWbixoy730cIpZR/dufMScOeacqlWyUvZuwvr4Eg1aj3rVGpmTPper
	FXi52Q+44F7QYoIRypbOxhFEkKxOaqDFteq1OvGSsFvn7SMOPZCN/VpMvksuBAiADfj6Gg9MXQA
	MjG7bFETOgLFSJ0uInow0J3gDGk67gvTUZhozehHmphQVYJwutzKoRdxraA9GYCSmTcb95f8kCZ
	zAikPpv7MYSkprOc2usfIPgKE2BQ=
X-Received: by 2002:a05:600c:8b2f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bc0ed14c6emr108887455e9.9.1796901478345;
        Thu, 10 Dec 2026 03:17:58 -0800 (PST)
Received: from llm-01.drunkbatya.int (ec2-52-57-49-181.eu-central-1.compute.amazonaws.com. [52.57.49.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm60456875e9.13.2026.12.10.03.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:17:57 -0800 (PST)
From: Max Andreev <drunkbatya.js@gmail.com>
To: Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Max Andreev <drunkbatya.js@gmail.com>,
	stable@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
Date: Thu, 10 Dec 2026 11:17:40 +0000
Message-ID: <20261210111741.79633-1-drunkbatya.js@gmail.com>
X-Mailer: git-send-email 2.47.3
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

On FRS TCPC stops sinking and starts sourcing VBUS by itself.
TCPM finds out about it through the TCPM_SOURCING_VBUS event
and sets vbus_source, but nobody sets vbus_charge back to false
and calls power_supply_changed().

This is another part of the same problem as commit 863c74a0a63c
("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
On FRS TCPC switches the power role on its own, and TCPM needs to
update its state to match. That commit lets the TCPC driver know about it,
while this one fixes TCPM's own sink flag.

The port's power supply still reports being online with the old
voltage and current, even though the port is now sourcing power.
On Pixel 11 Pro XL the charging session is not closed and the
battery defender state is not reset, this makes charging throttle
after the next attach.

Clear vbus_charge together with setting vbus_source.

Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role SWAP(FRS)")
Cc: stable@vger.kernel.org
Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>

---
I'm also not test theese changes on mainline, but tested on Pixel 11 Pro XL vendor
kernel 6.1 with the same vbus_source and charge handling flow as in mainline.
---
 drivers/usb/typec/tcpm/tcpm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index b95946d42162..c966138dedfa 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread_work *work)
 			    port->state == FR_SWAP_SNK_SRC_SOURCE_VBUS_APPLIED) {
 				tcpm_log(port, "sourcing vbus");
 				port->vbus_source = true;
+				if (port->vbus_charge) {
+					port->vbus_charge = false;
+					power_supply_changed(port->psy);
+				}
 				_tcpm_pd_vbus_on(port);
 			} else {
 				tcpm_log(port, "Discarding sourcing vbus! Invalid state %s",
-- 
2.47.3

