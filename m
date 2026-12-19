Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661292;
	b=U/0OInpCS+0odqyn9c2xreg8lzl/boc9fh6eIYta5fkHF/+W2Hqcu3cN/pIDeqFPEHPN
	 BcaMjz30T64sngH34nJmZ3+Gkkav3CEzTybl84vxRy4au/X2VGHLISc84opQvBd23JroG
	 fhqSKwiScvs0nN2k6KWYEArwNDlMFgbd4UQEXId7xyvzexwtcVV7Y1EgqZvk+zztO1Klo
	 1tHbfsk7a6Ve1RJGovIjoI7A2uml/4v0htVAXCkuPHOHBmbmGkNbOji49gREy81gReyvs
	 VJk0Lr4wLg5dJMGBSy+dBFwVUSu5TmwXcgOSzpShcDZXNTgBtdiAs7+5I/U4lwKNwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
	b=PEXNZgbxmS6x+MDlrrN5+KBUjUknc+j3z6sZwKhSp1oVXrfcrpgFAzA/4Y0wW7O9KChR
	 RlW2jS+XFBMSwdlsfzHiO/qGHBt8+231IFYbU/BlRgxcVR7XiCOZ3t7jRpIt0PdaBR6LA
	 KYhBJbPW8aGWEqTqvao2WHp09BKsPyvqdTzahGmot7buaHc1aDuGa/u63ZOYRlxiATj5a
	 M99PYiSeR/mWoQ8XoAbh58jMToQeJgoK3p/y6FdeYv2FcTNmeDszBTm2iiLMEJWY8+ncP
	 JK5k+CynNYwF7tNyOFqyq0gmkRhgdsQQuEQmxSAqo4zd6haoW6sqOxTBk9l5flkximQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ncc7RLSu;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8DA606A6B0
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8DA606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ncc7RLSu
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so1946692a12.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661291; x=1798266091; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=Ncc7RLSuk8pt3jdF0n5qe6V8Ga11tbpJ9z8QU3OdwNPqTFb+GLEXohJ9U8V+RJbPWS
         0GpHFx3AiCzLMaOiq73q9xR+zKEefTXGH5ZyA2JxEkM1TokFESswWhpkLokU7tKN8TS0
         cQxFRLO0D1FGGwwlqZ7qk09r3BZixJjP85+1ShLmk9A6DtM0y6plkMjRgu4FHzZkC7xO
         EgmyKRUCvqzH0cW7QlzS/AqxIIS4hI6FJ+ob99P8XZXQpIlZd4sD3SAc/4NJ9vtlKLP/
         4lnhwIfsFpBPXtcVm4pxO9nm16rnhVsNiG1IJJtAEIwkQw2VAWmVu0bPRqa2eyL4DRSG
         JM3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661291; x=1798266091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=P0Qh0ZEZrsGtqUv0V9TiE8YDmJoLwY/PZ4QM+dlT+GlpPFGs8U46Z6iwXU7/WbmIOr
         V/G2U86Wo3E864Nprq6aghRshv2ykW0d2p9mk00EVjxrGdfIMroNYxV/TDMqomA3Xb17
         cdzXEFvIRspL0QqtGaLjSxXor23uvVBxMWq16Mvf59BeRI8gaE8xSeql1PshfpyUU5JP
         60GuCUt3PZj5Zk0QDzLOppjUXd+JpjUz9HPeQsHuK6bTIdu5QF2bqgVPH3UQdwJbenyP
         3ilOSBW0Yl5J5x5/gwh4sRi65qeIqyebFIk5h8+j22iXSO0KY/Brmamd5I+fEJecSVAC
         rttQ==
X-Forwarded-Encrypted: i=1; AL+hErE9DhkW2MVMsX7nwKhX/FIq9BwzqECFlwsovmcJlJQLaqIRxuDhysutBPp1BDifyi7ltWcZ8QYWEik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxDvQNa8QsTiiZY9MYadSAAiJfE5qHPDYj0D2sDmByhmemIEhb
	QnqK/7XnpK9BDMoldjKyg6eNxhavUwRDjHjpK1aoX9yi1k324ae+gdBmyCtl/9PB3CK7Xz0QG/5
	UHtK8UefXm8VaB70cag==
X-Received: from pgjg19.prod.google.com ([2002:a05:6a02:8153:b0:ce1:69f9:cfae])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328e:b0:423:ca4:23c1 with SMTP id adf61e73a8af0-42cb6baf0abmr819144637.39.1797661290556;
 Fri, 18 Dec 2026 22:21:30 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:21 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1226; i=rdbabiera@google.com;
 h=from:subject; bh=NNXzPyQIHz3pCcqqLbh/8SuiGCX5It1dGu6MPdaFUVI=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJ/Li7atbvoy6wQnej/9hvO/2m7wpS6+MdTbpb7p
 xcxSKl7dJSyMIhxMciKKbJwl1ySPhW+14HDqngBzBxWJpAhDFycAjCR4+8ZGfq+xNd3KXJkBvi/
 b6lxLqxvfP/k6vrtQnPOy+yesW1iZDfDX4meW09UIrJ3bm+0EnS+V/pq8teQ4yoOT9ZPmPkz6pP nBU4A
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-14-rdbabiera@google.com>
Subject: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against the
 soft connect
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

dwc3_gadget_exit() can set SUSPHY while a concurrent pullup is in the
middle of the soft reset in dwc3_gadget_soft_connect(). A glue that
keeps the usb3 phy out of suspend for the reset then sees it suspend
mid-sequence. On Google Tensor, the next phy register access causes a
fabric timeout.

Take dwc->connect_mutex around the SUSPHY update in dwc3_gadget_exit(),
as the soft connect paths already hold it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8..c902e759ab5b 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -5017,7 +5017,12 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
+
+	/* Don't set SUSPHY while a concurrent pullup is in soft reset */
+	mutex_lock(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
+	mutex_unlock(&dwc->connect_mutex);
+
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
 	usb_put_gadget(dwc->gadget);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

