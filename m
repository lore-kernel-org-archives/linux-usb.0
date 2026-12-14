Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236606;
	b=YfOUR9Rv8FxYXnx3LQi++2UuROhC/7zsQafAd6WIHiY+tB/O2O5h/bJabCFxtgDciUou
	 XDoJiLimiRfcicOubxBxdW8Y4x2duejWXAcLE44bjpgVVYjgFrvr/OLL4a+wEJQpNLAgc
	 IMRlnKH6TzLUHx2vSAuzkDREGc4NLb4FXQLw5jJHcK2nFfls5fwfIkZx4k1/Ps6OFAw3G
	 7aSJnA+wpB7CjNejgZGAmQbeUa4kERHT/sdV34NjrTeyeaETo0LgenUa6PTc+vZxlAOha
	 xptREgbrq883XmQTR+RefkEr4PIvfBMIhKfbUL1RjA3dV2ns/9pa7cMviA/x8z5n7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DpSFD06HuZ0dWcDPVfRVITB4UarFZOjPfroOkp+sV2M=;
	b=0Q7psP2XOT1ze9XXuSAK4SmYGE7jILXMc91zTWYR+5EHuJ+62QCP6z94pk+XcYcaGLMm
	 Xc1+K7s3k7UDMt9K4cco8ErI6kAczcwr54z7O+X447CSP9j5tJZVd2pEURCAio7Htx+E6
	 KoIPnKLR8AEe9JE/0iZ9tqXtJVq1eoiaw4q7oaZGVqd/HX3kz3s12PRhbE8J2k9vFrFC/
	 FMCIS4iEagOGlAmd+UOjyxA95JW2xpr3IdMewxlfQUpjgJEcwcSlFMNiWqXdrGH13kNSa
	 Y3KiRnQrsPOJ9/Lw7nGikXGZA5E7naRWGatJtRTVI/WLUBUen3oLisAnFw/8vI3EBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVvakVh9;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD66606A696
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD66606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVvakVh9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so7417875eec.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 00:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236605; x=1797841405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DpSFD06HuZ0dWcDPVfRVITB4UarFZOjPfroOkp+sV2M=;
        b=OVvakVh9NFk4pIKX4pZX+lAAEKjixJR2/7K1AHkmJZ5u/lmMCL+//ySJ9FsLT32Wq3
         /SpcJhTS21Ff6/aT8N5O4LSfO3veXnjN7q7f4Omiaez3fOApLxwjIxeDOxEbhHyMN/K2
         YW55qia6s/QD5nu78lJKrUodG5r1FjH2Yps6Pge82B0RIKlh/hr6MmrDyo0ujQbBPqPF
         fxFi9ibKeVixfaUv0Cuirdnnj3K6vsApMfWVMYIqTlUKNCPgwcM2/nS1kFmvEQcy+3RL
         Ue3VdIUxTj4/r+YEeZZpPuj5ibhfP5SvQctlpQQlbEJZ8AGR5RxZtOUJlVmmbr/IUofN
         Iong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236605; x=1797841405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpSFD06HuZ0dWcDPVfRVITB4UarFZOjPfroOkp+sV2M=;
        b=gMuqX8w5kcdBoCgODKA4qAThoLJ8o/aD09cq69ipE3an/OYIMfWpuXia4LL8L4FvJO
         sTNQQ5dcZ0vqy6ZBjPLQVjeoS7etOeePHLiYO8QH7/vHrTMB7o5jdq60j5W33T6aC+V2
         iciXHSi/E8RhZQ6Ua/HGOVioFHiv4wZt5opF4KXrDhFWVNb/yMy8dioqdAt64RAJasgk
         h4fYkhaEWwAprAbyfqinTDCb12AI/hYyRO2LpMbggaYK8+OuvHgWCwsUtTBVxAMocYyj
         HvICd2Ina9OUM6emi2X+hyW/GRV51FFW7Sg1iFX5ke3BWLIbFC6bE5mH0PFhyJu2JXnR
         SCIg==
X-Gm-Message-State: AB4q+uG7mZHR3qLoeY8pdhIpGXNffgBlIwijLKPcBSabOHcsVZ9Y/Mdy
	eo2ZBlkNlS1jNWWicyLnUaKq+Xh1A3cw8Tv30xXlr0BvBxJbjhIS8aqFjUZOJ/z8
X-Gm-Gg: AZFdTZeB7M0V6OVlUx8HAFbVWVF+aGDTvE2zSF6zb3DU91sedzCKUmZk6U5rWJxzyPJ
	Q0jNtMOb4M2/U+6KgeDII3LTkeUnJvrSTiUX7yr38r7M296cwkuDrm+5pqlGOOl4zZdAS0NSt2O
	nRuow06Qhdb8EcTDxIILVD6lb3TrdGTKF+xqpN9wFzRfiMRm9ao0ixmXsGl0qhV2oKHGZDqoszt
	K1kJj4wj56ye9cavmetHtNviio9Gj//W5LEBu17xT+Ir9Y7XDI+beqUl+TqPNpcOKwGpKl94f9/
	Ob3fde44uEk6tsxMjZE8vDRiqRbu1Nr9uKrdbhdP8JipmryLm5JTyqLbOxSzEIiNAAsj5/diYXu
	Hj+Sk1YgKsuAG/K4oJsfcB2YHW+P3aNYD9rdQMg3DTDrT1B/KGMIS8wzpYpMUYDV0+0nzskbusA
	ZwUudZvMNKZ3pWU7qw3uLzerAyamNiZVyQLiro6FSYT2YQbFQK6Ov/tZ+nF2OlqKrxM1W4eSUxN
	OGaqTB2ym8H4AXekWG5VeZn7YTLFDzLLcaqK314OD0lNMHsK8VLo+xvhGnt4KYScylfLg2THB20
	rYgxdJ5k4ghe6h34QkgV/+RKOb2qL+uqdtQueblscKbNTqekJ1yaAgAT+ozzVCBrGSUAQzbqRKj
	BIjkYI8gosS1UWHhXsaMCy7DK7TAjoexExh4yfChByIPR
X-Received: by 2002:a05:7300:7304:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-389f631281emr7728810eec.11.1797236605415;
        Mon, 14 Dec 2026 00:23:25 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm26819455eec.3.2026.12.14.00.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:23:25 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	christophe.jaillet@wanadoo.fr,
	trintaeoitogc@gmail.com,
	nogikh@google.com,
	skunkolee@gmail.com,
	x-professor@outlook.com,
	aichao@kylinos.cn
Cc: linux-usb@vger.kernel.org,
	syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
Subject: [PATCH] usb: gadget: midi2: disable endpoints in the disable callback
Date: Mon, 14 Dec 2026 05:23:13 -0300
Message-ID: <20261214082313.118751-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

In dummy_hcd's find_endpoint(), this can end in a use-after-free at
`if (ep->desc->bEndpointAddress == address)` because when a gadget is
disabled, the function's USB endpoints are never disabled.

Fixes: 8b645922b223 ("usb: gadget: Add support for USB MIDI 2.0 function driver")
Reported-by: syzbot+ba7702afee9d7d1375f0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ba7702afee9d7d1375f0
Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
---
 drivers/usb/gadget/function/f_midi2.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
index c02d6f11be14..f285e6ea2dd4 100644
--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -1453,11 +1453,24 @@ static int f_midi2_setup(struct usb_function *fn,
 	return usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
 }
 
+static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
+{
+	if (usb_ep->usb_ep)
+		usb_ep_disable(usb_ep->usb_ep);
+}
+
 /* gadget function disable callback */
 static void f_midi2_disable(struct usb_function *fn)
 {
 	struct f_midi2 *midi2 = func_to_midi2(fn);
+	int i;
 
+	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
+	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
+	for (i = 0; i < midi2->num_eps; i++) {
+		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
+		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
+	}
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
 }
 
@@ -2092,7 +2105,6 @@ static void f_midi2_unbind(struct usb_configuration *c, struct usb_function *f)
 		f_midi2_free_ep(&midi2->midi2_eps[i].ep_in);
 		f_midi2_free_ep(&midi2->midi2_eps[i].ep_out);
 	}
-
 	usb_free_all_descriptors(f);
 }
 
-- 
2.54.0

