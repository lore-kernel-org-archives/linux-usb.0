Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377800;
	b=EJz73muyQ/P9Zd0Fy86As1bWGBc1Ft35w8kH1nboqksT07jN1jC2PK+70fNtS/ah8lyf
	 vb5S4r1owda5SVxaQ2OW3Ys5Wh81SB8TXzkggt6rvz+mtbLt+ev8Zd7hQJZyL3dN4pSJp
	 MtH1OR6Vp2D42YL8WZc4NHKU5MsV9jm+REByKlO7EukFIBxbYFbC9gfcjloAvi9mk/1GP
	 ZoD587v25+5UGduLWigTZ2tHLdlmi0Gc+qG0HLRVTN+o30oVXAusCtXvWMxEEhcFjfzPt
	 JuGwd+HobNPefLkOim3/IYh7Uenwnlpw990HoqrZygDhjfPoBijJiUcvvgdGOAs/fZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
	b=eFrSwQuvJe07dkh5CwKbNWhdcFY593HlOczpE13RnRwTRYqPaC4LNXcg9RHBYbkNr/57
	 l/dVrmWz4FnRImvf5+WKiw3eUIjQIvoE6TmJmDn3Ew+xVLuWLa7ofgIQb2SnJvozzXwcN
	 KooHUYLyb4n+BZOULxLo1bgAoPKhMeT/3wKW9FJDyuY3Kbg9NVC41IkCqmTskOcLxtT1D
	 ssi6HlZqs6RVP+Yxrfi+IpG8vnvyv1TXJGIOdCu4nvg1rQjfAJnBBa4ngV62BGFRkhr2p
	 QEyq949hH/p3cCNV49OGL62euKH0CkdVNKaBfYlfs648fzSIgCe5Y8kg/oaCXiRvcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4ER2Hp8;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF80606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4ER2Hp8
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so3317327eec.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377799; x=1797982599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
        b=r4ER2Hp8s6xuIE4rY3c5edCqWYP4CxZ5BV1emnjMeReMu3GEOfxTf+Nf1PQpBMsdBk
         4fgxsiqURttFOR8ohiOWC3dOyeN2c29MN41cOkeyne+vqpslzUBzP8d/wbjKz/dQ0O5N
         XzEhJVdTpw8v4Wxs3WQ1kkUKDShgiGfv/LoCMakpB4BKBA955hmztOOTJgTiOpGMlQUy
         k6eXtZi8RPTMvXhdgO+yu6xbz9rdMc+an7hJFBZ3OAlFqcB19p87NlmSZqdrEToR/7Zt
         1UrvQIn5+oh7FzPasNqtzW8ZBydOA3LILhp/tvWFvFFelqpmfuBuDEjksIzxuCF+cNZg
         wTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377799; x=1797982599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqtnImAqxfcc5hTAQNVf2mNgGnkZWkIEGWxdZfEZqQ0=;
        b=ew0aW88KpvPtEnNGhXf12EiHL40mSzS3wW5v9+d/tNu2jVW3IZBa4mpBAqYDDzcucf
         kxWJkhGsZpJ3uA2DBaSP+HzndWYmOjpUnLfULb74AAvU4i+mqKl+IwDq3ldtsCiJXkpn
         XwwmvNSwpjxN3d6WhciFIwh7bq87Ir9oWSUKqwW5cO7QrEnv8wUN0LkQuW2Kng5oigXg
         ZmPovSWHrcYrsO553iwcDkq63isf5ztp16a4ZoX9yvmhmT4HEROeBtSZnhvbiF2cY/zE
         VmguhlGsiySszsTGbIxwglOyci6eHgsUqI7LnEkGVJ0JI+7krEBBmXnFn4evf4/x8Nqw
         sPIg==
X-Forwarded-Encrypted: i=1; AL+hErGmYUBQ8CDrVe5NbaLtGFAnYtxSUvUkShzndJjmx4fasu+FdjXmrOmnd9Q1Q9dH00JWjosP3uVifng=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfO95V1lkHUNcT34jXF7TKXDZHSWTiIn/dtMnAWhDmUvRUIdp
	FKIBpPaRsa/EFFJKa9OFnRsDUUxo11ILGWH68tzP7lsSXwxVOSCmuwYRIuCPNXlV
X-Gm-Gg: AZFdTZet0HwbrxwLbMnzE6rgtev/y9MN14PIaCWML8Ji9HIZNcYLwaoequAxLr6IsDx
	aFjO5Qg+FNL4hHX6/iDKIypAST/m3cVwu+3IFkhhY/rCNUHkMPJaos/0FAsqORoEP1H5uVCeMNo
	xc/sgHWuFrIHjLdFKlnun+Xo0MPqgIQkpcXgzwZgjjjskHeGt793mFS8s9WRtuOwgVLhlwr3BmX
	ZOqVGxgulNIXDojAHPVxtkrIWTd/Rbq1p89MVD9ZkOweumI6T6Qg8gW7yco4eeQS2FQR8ApSZoe
	Z1p2Oov31OAyv98aTTGBUxZLGSBZ0OunUktEL36qLTGsWB8Mgq6zLfOy+wlYtF5reniEsqpO9sw
	fvcrHjLTuswLpFv6lNZu3eFpGt77CrQVxxnjMYYHSOby8djIGaf0t8zqnn+9pw6T0ZzsyUBkvzG
	F+cNTAM95W73EbrUibrVdZqumPfGvCsdvJq6siTuOjLaNBaOkhOxpbNgH2lf3NjZMYqir2pC+dH
	p6yh+G7z/xhxfgHCzVGrHbEel7LiA45D/DMA/QkdbEx33Sj+rSIAQrMaj9h0TZvg+AASKNKuh2b
	xTQZSIYDuO1Af8MPmMtIo5Vhqs9DGeOndEO1wBuFpu/ezyBH/rzFP3o0/n1DBfEkdGixsvgAL74
	MA1OScWvrIeKC3NCtXAKUXJ5W4PuRtw==
X-Received: by 2002:a05:7300:6d2b:b0:38a:5166:88f5 with SMTP id 5a478bee46e88-38a577f6ecdmr280503eec.28.1797377799083;
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:38 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED fixes
Date: Tue, 15 Dec 2026 15:36:28 -0800
Message-ID: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The driver configures the gamepad by querying the MCU after probe and
then registers the configuration attributes and the multicolor LED.
Several paths around that setup and around power management leave the
device half configured or still reachable after teardown, and the
brightness callback can be reached from a context that must not sleep.
This series closes those gaps and corrects the reply handling that costs
a needless timeout. All six patches are fixes, each with a Fixes tag and
a Cc stable line.

  - Patch 1: Stop and close the device when the configuration probe
    fails.
  - Patch 2: Mark a reply as stray only when the wait expired or was
    interrupted.
  - Patch 3: Cancel the setup work on suspend rather than disable it, so
    it can be queued again.
  - Patch 4: Queue the setup work again on a resume that leaves the
    interface unreset.
  - Patch 5: Register the RGB LED callback as a blocking brightness op
    and close its gate before the transport is stopped.
  - Patch 6: Retry the MCU queries when setup fails, with a delay that
    grows on each attempt.

Derek J. Clark (6):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Retry the device query when setup fails

 drivers/hid/hid-lenovo-go-s.c | 281 +++++++++++++++++++++++-----------
 1 file changed, 191 insertions(+), 90 deletions(-)


base-commit: 52a657c482cab1c8054ed1ed5acdfe5f7200bda3
---
v2:
 - Clear the driver data pointer when the configuration probe fails.
 - Report the interface as ready only when the probe succeeded.
 - Unregister the LED class device when devm_device_add_group() fails.
 - Check the configuration state once before queueing setup on resume.
 - Drop the schedule_delayed_work() check when queueing setup.
 - Gate every MCU write while suspended, not only brightness writes.
 - Drain queued LED work before the transport is stopped.
 - Unregister the LED class device before the transport is closed.
 - Guard the unregister and the suspend drain on the registered flag.
 - Hold led_access while an RGB profile is composed and written.
 - Clamp brightness above the maximum and publish the applied value.
 - Clear the suspended flag once on a resume that resets the device.
 - Clear the setup attempt count on resume.
v1: https://lore.kernel.org/all/20261211005908.1162868-1-derekjohn.clark@gmail.com/

-- 
2.56.1

