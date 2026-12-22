Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929303;
	b=RVa7G33s/rEI0gsF1280WW+opPJiRM1qiBo3pYOsPsp+Kk6UCH4bqaJuWA8jIdN6RJxr
	 QDpprhxWvwW8GKRgr9DChozkvL9E24SphN30oqK8Lyw5uFzwuQpb8qIcIbYz2SRb2a7nG
	 mUQDBA08m+rgmgpCfT+DUa6M0k5ir/Ib9wtbkMbNV0OMISrm7+/tFlnL5WcilIF4fXRXh
	 sa1uZwGf02iZYZbmn2eRAtidrz3M+qk4b2jbw6G+1XZe3CcGgQccC9TWR1LjPopJXQg9F
	 N3EZ7j5J9MpHhAQsPhcgHaB8roahzBemslzfija13rOQr0dTAH7fiby3QOhjPGCEX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
	b=yECj/Q7MuiWRN1/ZmcweRHOTxPkPMiR7NbYq3w/a3mjQW2wTI12Fb2/95+RQ0H7VKeOW
	 3KRIHzEvNcz4TFzG9JJwWc7JVXjULwMqCwNnXxf614DT58/zq1vBOprhA/KzuWwUY2Wq/
	 Sfp2x2SXW4RqoLX9SpuTvV6Ptyh8NP3SMlhAhJqsGP9AOj7hJRMmU7I8B67D6M4SDTRzW
	 SeA7n/FHdqvfyTTvLg/NLC73dl7rXuYoD4lDupkL0PFDbWAtNXVx1hnRC31FQe0oJmyzC
	 5ZHAG8EsPgii/MQRVSFj3SH+LaJ+d++x/WKQtKRmDBk8+zaKdVqQmrWizdfsCQ3h8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGit6hMo;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEDF606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGit6hMo
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f596345d15so3340645ad.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929302; x=1798534102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
        b=tGit6hMoxAeEkuS++RUl/TJzVo7wZ3ZQ8aizH7ylK2I2I/ECXJNeQObs9WYn9Ns4Of
         wjA3bAKIEi04C5pRkaNgOW2Hh0dspz4iOo9BAP3yz9KbKZ4liNM+iU+eEcEQLj+n122Z
         TxEaUTUB4U0MDo2cmUTqoPERamj7HnsthVpZYkHQgbtlsNgL4QqbYzRwmdLzCnIM43kY
         1OMeCzAxiKDLTRjR4G5Ip+IjzMFMK+vysJzaCS3At+QltDd0wrerRpkCTDzWwmX2WkUO
         BgG9Xuag7vk1RJPJROWLP18a8hzh5gfyuNfjwCcVIP485MBi8hAArHSWbczn6640LPwZ
         yQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929302; x=1798534102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Pn6UiaOvJo0hm6KvB8Ym/VXH6yyx5Dfhsx806uLWmk=;
        b=fTY5nOOpFb9wjXGfI1rjAvjApLl/bqcLujIqm25Jyh+KNK5JHLDWxk3kE5ZLuzSKFr
         zVB76oOKE8Hs+zZJMlo9rgYE0vsRPkTVyRqj/ERxURKZXS6bDvzSb+qiXi8FbRXplszV
         r0EA0GgGQckM7+HlDvfFRFos+Jtzq1qyAVzJTxEBrY3/H0bgqe4nkGMKvIu/HvQ+jCTf
         ukazQ5TO9sU6T5Mxj/BJC4m0GEj4vEmV9GSlAwbrdtIyEHS/dlacfd4ZsdaOClfLaxJu
         3F5o2NVztQFv2WW9DqDCtbtaDAfBYJJwyAqBMpOTCLL/3hgpS20Tzhif1y6qg3Xt1gFB
         HXVQ==
X-Forwarded-Encrypted: i=1; AL+hErH5KgLZC8D0Hi3uAQVRh20+2I2ybUELVUPxh2uXHEt+wi6ue11NlSzMMvgUkIpOEqTaKFdweiPxwBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5prmEO0L/a4Orm9q1z+DWM2ZeexR5n+VkeLwwNV+IQoG14peX
	cHO7JP4mSaCX/dyu4cKQgIpy3Ats0LQXwrY69OedCh1Rjbrze5wvy8vW
X-Gm-Gg: AZFdTZe9l0q/Kp3B8gcUhi/+fEQLZvyUKc03tFpI5j5zzQOzpsIUPrZ/mXS0DjSpKxd
	/cPdUtxi5DlwFi0C2MbUjEMdXa/nkWVzJ/D3NYQRAWZstMg4XycvqdxShy6BRYIa6OEYMMqhO0Y
	x1nmnE4b5dJzdbbXaVic6UsyzxFd4wgtDAePMNJrZSbnht0ZPg7bnT5zT8xctWsWaSJ65cQSCi1
	RXD6IzZaS8fS8BQBvs9DYegRPTq1bEE+4hNq7LUCUzJoCLOcsB1e+12McgfzVu4GdiwACU8+080
	16Bnv+iX2zEGu36N4ffI/SdlYyU6O+XhX+4aPHnSbix9rLFvmHm2yepHyH2t94XwUQzCeOlHXoS
	KXIznXVj4jLfXt9qE5Ts4HluMt3vM1w2uHnnfXxztu/4EK3byfvxtgFx0oC8BNjr5KoGSGEJ5of
	i7jTqed8Bwdch1XwCw97OdPI5Iz3Xwt52V/osdpCLMASn7HFOsCkCgzJDsM0PKB5ZnHOzGSkuGj
	oBVtD/TApZHAvkrWSTCrn71d9+pX9oU0JP96+2ztH+gWPvJO0QO7Cu6+Zt5KoDg7qOtvTpuP3wh
	9fdfatoh6QA3uzapdfTHTY5aQa0v7U1aMxLCFO2XE+LQMY7lsGHPWxZ8WjLsbcJ/NBf63/CODTm
	ozSDWoqw8GIIyOiggPiLJx15/i7p3+rkHlbZFrFeRXQTWRPoh5I9wh8Xz46a8kqGtDi8Z0Ol62K
	NT01gFwmyBB/h5pg==
X-Received: by 2002:a17:903:1c3:b0:2f7:31f2:4816 with SMTP id d9443c01a7336-2f772325dd3mr12813245ad.38.1797929302314;
        Tue, 22 Dec 2026 00:48:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm49963965ad.58.2026.12.22.00.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:21 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] net: usb: usbnet: fix BQL reset and disconnect teardown races
Date: Tue, 22 Dec 2026 16:48:13 +0800
Message-Id: <20261222084816.1993819-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series fixes a Byte Queue Limits (BQL) BUG_ON panic for
FLAG_AVOID_UNLINK_URBS drivers (aqc111) and closes disconnect teardown
races in usbnet:

1. Avoid calling netdev_reset_queue() in usbnet_stop() when
   usbnet_terminate_urbs() did not run and in usbnet_open() for
   FLAG_AVOID_UNLINK_URBS drivers, preventing dql_completed() BUG_ON
   panics when surviving TX URBs complete while down, on reopen, on
   suspend, or on down-state disconnect.
2. Preserve EVENT_UNPLUG atomically across usbnet_stop() via
   set_mask_bits() and gate open, TX, interrupt status/resubmit, and
   error-throttle paths once closing or unplugging.
3. Terminate URBs for FLAG_AVOID_UNLINK_URBS on disconnect (including
   when already down, kicking dev->bh_work if dev->done is non-empty),
   detach under rtnl_lock(), kill dev->interrupt and drain delay/bh_work/
   kevent and dev->rxq_pause before ->unbind(), re-cancel kevent/bh_work
   after ->unbind(), and update the FLAG_AVOID_UNLINK_URBS header comment.

Changes from v2:
- Split the single v2 patch into three bisectable commits (fixing the BQL
  reset bug first so down-state disconnect URB termination in patch 3/3
  never exposes a dql_completed() BUG_ON window).
- Fix the FLAG_AVOID_UNLINK_URBS BQL BUG_ON panic in dql_completed() in
  both usbnet_stop() and usbnet_open() (down-state disconnect crash
  reported by Sashiko AI review on v2).
- Update the FLAG_AVOID_UNLINK_URBS comment in include/linux/usb/usbnet.h.
- Document netif_device_detach(), usbnet_purge_paused_rxq(), and the
  post-unbind cancel_work_sync() calls (needed for subdriver workers such
  as sierra_net_kevent or asix phylink calling usbnet_link_change() ->
  usbnet_defer_kevent() until ->unbind() stops them).
- Replace the inaccurate soft_unbind mention with the in-tree
  two-interface CDC case where the status endpoint lives on the control
  interface while the data interface is unbound first.
- Clarify that defer_bh() still queues bh_work for completing URBs and
  full teardown synchronization relies on URB termination and work/timer
  cancellation ordering.

v2: https://lore.kernel.org/all/20261221032225.43089-1-shunsheng1218@gmail.com/
v1: https://lore.kernel.org/all/20261218015742.2804569-1-shunsheng1218@gmail.com/
Sashiko v2 review: https://lore.kernel.org/all/sashiko-outbox-283691@kernel.org/
Sashiko v1 review: https://lore.kernel.org/all/179790535758.3133.534762785934964579@kernel.org/

Verification and disclosure:
- Build-tested after each commit on x86_64 and arm64 with W=1 and
  KCFLAGS="-Werror" (both usbnet.o and aqc111.o); checkpatch.pl --strict
  reports 0 errors, 0 warnings, 0 checks on all three patches.
- Verified in QEMU over dummy_hcd with CONFIG_BQL=y, KASAN, lockdep
  (PROVE_LOCKING), DEBUG_OBJECTS, and kprobes on usb_submit_urb(),
  usbnet_bh_work(), and free_netdev():
  - v2 negative controls reproduced kernel BUG at
    lib/dynamic_queue_limits.c:99 in dql_completed() on both down-state
    disconnect and ifdown -> ifup reopen with in-flight bulk-OUT TX URBs;
  - patch 1/3 alone (targeted BQL reopen check only, not full teardown
    regression): passed BQL_REOPEN_TEST with 0 dql_completed() BUG_ON and
    dql_inp=0, while the subsequent rmmod disconnect still triggered the
    pre-existing EVENT_UNPLUG/kevent ODEBUG warning addressed by patches
    2/3 and 3/3;
  - full 3-patch v3 series (all 6 positive suites): passed down-state
    disconnect BQL, reopen BQL, natural down TX completion, concurrent
    ifdown + disconnect TOCTOU stress, orphaned dev->done + pre-unbind
    kevent->bh_work race, multi-threaded TX/status flood + unplug, live
    sysfs unbind/bind, standard non-avoid-unlink drivers, and runtime PM
    autosuspend/resume with 0 KASAN, 0 ODEBUG, 0 lockdep, 0 WARN, and
    0 BUG.
- No physical USB Ethernet or aqc111 hardware was tested.
- AI tools assisted with initial static review, QEMU harness drafting,
  and patch/changelog drafting; all kernel code, analysis, and tests were
  reviewed and verified by the author.

Yaohan Li (3):
  net: usb: usbnet: avoid resetting BQL queue for FLAG_AVOID_UNLINK_URBS
  net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
  net: usb: usbnet: terminate URBs and drain work before unbind on
    disconnect

 drivers/net/usb/usbnet.c   | 61 ++++++++++++++++++++++++++++++++------
 include/linux/usb/usbnet.h |  3 +-
 2 files changed, 54 insertions(+), 10 deletions(-)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.0
