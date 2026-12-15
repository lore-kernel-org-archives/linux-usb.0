Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377804;
	b=ikR4ty/R2WH29H+RD0J6gyWbPN2f3KFRNyP1uKptE2pK/ZYcDQ+nk+rhlEcQfx1GQ1z0
	 9XFGnlMiwpql5UWqjjTdZcLaJiaSojveFzQNkNjxJQKZSJ4n3avDaWsuGcKL/XTvAFoJ1
	 XWXBoREKugDEDCkQYZeqrnoSwyw/qltfwa7b2AMzatfiLUs5xWzn+m1gdvtock9U4tmN4
	 nQZAxXosHlTA8k+7r3MXyfc66adt12CheFy/baTxKWfUdpqcXH9T/6YPjf54Fa63lN9I5
	 tbDakWuogyfg15cIwWmqaNE4V9TNU0tuhNcHUeTLHawT0ThGfNApD1eJQPaoDmTqrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
	b=s2ehYcJgpS8WdRKH1rl1TNCwbEku9ZnSJgi0G9bkae5tSWxsj3aRe3Uczv00lJ44+WPn
	 WqVr8UHWv5J3cxuUjvEJQCZRIghSIvyKa5JEKrXFtnFAmsqTX+nDNcFploc3T+S8OYgIT
	 CbeIwumqIPwFzgaTjkVPL3LjJGcbstW8mEHmauRALUXHoDto1KV1u399bLmZjtgLyk1yf
	 9aj2ui6jjM657Siv2AOwwjPZpwGkd3mtXeT8yn+nVC4oewXIcu8BeRN6r4lIGF46JY0mw
	 3rIFrewtCfbBM9WbZN8IaUs7BEwh6MzaAaXwkAPyYuCqQQxgc7AlkzNkv2TrUwzVZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F79606A332
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F79606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3874cf7625cso1918689eec.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377802; x=1797982602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=XG3lHh7GoxdLOSK72jnujF26eNIC15QtVcFEy2nnv0QtoUPg6zwKmf5MnIyb6yBI+k
         rBjZgg2sKqYzodEiGYqk5dtwGihH6o1ZAiKP81S7Q2wvvYflkpwo3AvMk5WUFJJ1MHcR
         RiaW4AbVyqIlTj4MdUvBy00LpJFk3A2HfKpYJlRPTEoEPtGPXPPuXS8Rh2unN3/4xRCe
         pLa7uIi4cTKfTTOqoaPq2YDmT+i9+wnLkWjOCM59baeit4RvBaSmrjkhXgLlHq0aad5c
         AmkqKERkupWuni2YSnKvakYM4ci9S/CiQ4OP6zbCewWC2M4cWQbD2kjM9fhu2fzI8eTO
         qqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377802; x=1797982602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=vrKKvZNq5GG2Ed8MDK9IDg136kRquyz6Ddvgp8P25aP145q/dw81TYhAKuYBd5nYCI
         xTpCzRY3IL9rgOrd/W/tT51bISU5Eg6OaY8IWTVeU0D4FnEdalc6OebII3ob7EfALOTi
         InbSP83RqS+N8z/Nz5uv8x5WqPAzU5kzTD88LyoJ0UlICoBdiYKARJwuxu8k4Vh4zZUS
         +NP97d0YEL6VlSqoV7lmgolik0G3khK7pqDPb/xky5BIMcdU4f0laMW0YzNX23zCXYrE
         /TB/WXVeTrzWhlD1dpC1YLL36wJQAs73oZ2SH+lGT6EvPfeiPTFs6ZB32JS5QkLXjq8Q
         lXUQ==
X-Forwarded-Encrypted: i=1; AL+hErHvYoJNT6Rg8YJivYapenF36yUSPSg3o1pddMoEsZlYbv6OH9+PIGa4fe3skdVNKtUh43qdB19Z4ao=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fy6QMdWnPNbpJ1X+aGBoVbyR16kkZ1Zt6So1DeqjK5eECot2
	vF37jpjiR2hEIes3lm393O4HfTUkc9JgjNaQx+1jce5jkdQuyJSxi4pb
X-Gm-Gg: AZFdTZcLX6cpKX4fCxWjr2pPv4htyQMtzBI4EljL7G0psttGZM6rrrHVCa8rHbREdTh
	kPinTpwVH8/xIAgEg4ohrjvQ/WvTxGDOpCSxOMzjRIEPGs/cH3F7MFDDo2YdUpGldohZxjC0EP0
	2mEC+zDbaN8rTr1MxQrW4aMHeHhbcryejIBIUeC8enXqd3Ypn/qNCbaOW1kmZOAT38A3CkJDRKy
	nAt4QHjDGoOC51NX5CHFiwEzllYmRP4r2mH85clOOBGI9tsbbFRZAVrrdAd+ZaU3r0kMfuxiyPO
	ThFWKJPUe18s0fiiz4mm+mDZOdyAdtNyVZHOe8Uhagg/oTkyfI07hW3bsrQ7DLnoKk47HlFiJiW
	5CF1mEl25Gc3Vgv/1Wyka99hAsqgqjaRyJ7Qe6h3mt237Lf7hKd2pDWx2z6/bfGqYjIQW5UUZwk
	ZcdIpJ1lwQCqXR0EAZ61MnXclzj91MVlUA4RD0fmX39tT2r/tFupLwOnTI8WO+tgG4Qe4rLHID8
	+N71SCy9SgNppJyA3IqHSMb1IoOn9tDTciBbZqK9ilQRk6RGPAG0W61RoJEsyXeeRjxIdEP5AfM
	KPRtY+M1eRVmLu4ZXSyREry8oLNHF8EZVmfbfX8gj8q2gWpsOjw9fUESRYuv3owG8yBtLp+Q7go
	A8pL0fBQadivvfeD/E9dhwW5hJzRFQg==
X-Received: by 2002:a05:7300:5b95:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-38a576588c9mr285735eec.13.1797377801384;
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Tue, 15 Dec 2026 15:36:31 -0800
Message-ID: <20261215233634.1433248-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group()
fails so the next attempt registers fresh.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index cbcd3c7622b5..53974522783c 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1606,6 +1606,9 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		/* Roll the classdev back so a re-queued setup registers it fresh. */
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1800,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

