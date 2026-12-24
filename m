Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133641;
	b=F7jVl61d6waklXkAxxwszZCgOiZNj7fZdGaNrWaynsiB1p3qmCjb5+G9NIaemjm/vukV
	 6ucZnjWJ7BKNwLcopSYcce1VtmkLJH/IX/gWCC762ampCRM/UbiLRBNoihnATcHvBS8nH
	 LTugyKdwr/IqiHuzgvEgnXfJ3IhJ33psVZ0zL4TyGSpGnaapG3sZXms4H/mHaOn6AbOfB
	 DzgZtPHC6hJzRXG9NjlrDR0fbu/UKJco8kssdwzeooAXf39yOeWcCFzNWaeEHqXqm6AnE
	 LFtxgnN8PyNhgtdzQSFRqef9TwNcwWgb9Eb1TRttcOno7vj5wdu6R/syPPhn1ooElSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133641;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7MYpImZcbAfEWojMsISIyL63jz6/lN18+uG1sjWg8qg=;
	b=CKh7OARRQv1B8RydnLV8wl7PRYDxhCoevojNGsx8BwDwV8sHH3rD7SJEsSvCqgaohHNw
	 3HN09Qz7VmB1RRzP5d4TjXnZWhMmXw2CcH+FmJdLQqF7Noo/fchjw4EbfZc9/imsxp20K
	 zFoxisrYQWrHiKbezVl5NqN6y9Xi2urJM5onp/Gu/ola2onunAwRivcAGSFSSTQuMGkLU
	 dzH3vNOP8QXNWksAnbNOi2+CrUfziTD/qHVFh9yW+QXZKFcL7hgwtBoyjxrKWWSOUG0y/
	 feIGFrr214rlAcD/wpBvQLSgoOwX6vVrvM+6dL9rzrMsnUEOiIXiYj677xBc7RaMojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="i/fr6qI9";
	arc=none smtp.remote-ip=91.218.175.194
Received: from out-194.mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678DD606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 17:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i/fr6qI9
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BR+UrWWbltksWbI6M3fyjTFsPyHAM99rfoFwQjvFl5I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133638; v=1; x=1798738438;
 b=i/fr6qI9/Q9nLW8KtHgInAGSpyjo24O6GTTJnm0gfeCOaX2eIm3HbgOCYL2Y7bPhJa4i7Eql
 T5Gz8iyz+G4fHtQ6p1ILBpJvoBaUOfsBKRnuMdplSm4hTB8hsyau67XeCYzTAIlPgAhnC5n0lGw
 nCge4xozAobgg5SGtoitxtcc=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a21df059daeed9d5;
	Thu, 24 Dec 2026 17:33:58 +0000
X-Mizu-Trace-ID: a21df059daeed9d5
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 0/2] USB: Fix resume of SanDisk U3 Cruzer Micro
Date: Fri, 25 Dec 2026 01:33:27 +0800
Message-ID: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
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

On a RPi 5, my SanDisk U3 Cruzer Micro (0781:5406) fails to resume and
comes back as a new device:

  usb 2-1: PM: failed to resume async: error -5
  usb 2-1: USB disconnect, device number 2
  usb 2-1: new high-speed USB device number 3 using xhci-hcd

Patch 1: Add the stick to the quirk list, so that it is reset on resume.
         Otherwise the first READ after resume hangs for about 30 s.
Patch 2: Accept its 1-byte Device Status reply again. usb_get_status()
         has rejected such replies since v3.12.

Tested with pm_test=devices and s2idle on a 7.4-rc7 based kernel. All 27
cycles passed with both patches, and all 19 hung without the quirk.
I only have this one stick and host.

Cheers,
Cheng-Yang
---

Cheng-Yang Chou (2):
  USB: quirks: Reset SanDisk U3 Cruzer on resume
  USB: core: Accept 1-byte Device Status replies

 drivers/usb/core/message.c | 14 ++++++++++++++
 drivers/usb/core/quirks.c  |  3 +++
 2 files changed, 17 insertions(+)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.56.1

