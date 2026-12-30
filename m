Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647151;
	b=T/BL1qXdinTnV/jLe+ZbQN9Z836FlJNqlvmnmLcBAnWq3A+I7HuFzu+3FOfxAp7r36F2
	 S10WF8u8jqu3a8WFz4gxe53jkVGQGwUgOQ5uau63NXQSp3yW2y7MemBUBxysEVHLEF88D
	 e498dMBS0oTRVdBkvzDcvwchufGXF1XDGLDR6ZE/7Vr4NwN5mWnuQS8sCuaXNmWBRlfdT
	 ofyOaWLgASCy3dRZdNV+eyoSXbavGMm71XCHv0f6BuB6hzQET76btBm5YsdXaIfKDw6YW
	 iHObTxQfLwZMP48RiOt19i59Wo4tPFRWInJ89r7hwsxTag6WtsIUrxIT0wfxfBuSIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F7BBkIc5GR2rHZxuzngWJkU37LFxsPbqTHpud1WQplg=;
	b=GSiBqPLc3BaGj0kPVcO2aYVbM3mh8Abc3hDjHyUs39eeAPJtYK6OOIfqa9IenPDZlsmn
	 VlinqATOdNjzddNYGwZlJJURHQJRoCMfBN860F9j/2yiXOQgFfCSLoMsfRO6a+7Dcqfb9
	 CVIaCYSeDB47YiA7R+7J5/hW5Fo1guXZtBOivPR0dO8i83P2RygDT8XZkd7FAlDzuztdO
	 79+Tx72J58aYucNxxMdrr0SjLgVC6XzT8Z8Hz9JlQVYKeqAcAWIFlKnvwwSFqWg8EhRDS
	 IK77C/DLuenErcahwLf1GAFlouTS5mPqI21MZLFjlOeUbmEVkiAkNAPHoPNRkQKYC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/PRO4tF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81349606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/PRO4tF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16AE41F000DA;
	Wed, 30 Dec 2026 16:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647151;
	bh=F7BBkIc5GR2rHZxuzngWJkU37LFxsPbqTHpud1WQplg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h/PRO4tFH0bvC6wLEPnvkEXyp9JT6+JT6MY8QdNz62yddrRUC66D9uiAIro/Xd7Mq
	 20kR88H2rM0tT60vxnLXAuHkAJxnbygcjkcCR97sNwylgwpdyYKezQHDXjWlGGGdjU
	 FshReZcRHVe9/T0csj8j5Bk78RwOKrNOJ8TC1OqUPoxMchDtBDpSzeug/xoWkXJY1X
	 zn5neZ5kVRtCM+Kd6aHcEWbcUhXl0CVFg1V8ca9obb+Sumi6ZO66WsoeilH/m3Fr/C
	 jPgbZp/bSp5nFFC2jp22h5jeciV5yYhrRksu8pW6lmRWujMwstTKua3Xd1J3IiXOzj
	 DZWh52P1JUcrg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org,
	Michael Grzeschik <mgr@kernel.org>,
	Jayant Chowdhary <jchowdhary@google.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kuen-Han Tsai <khtsai@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 1/4] usb: gadget: uvc: destroy the workers when the last user is gone
Date: Wed, 30 Dec 2026 11:12:24 -0500
Message-ID: <20261230161227.2525169-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230161227.2525169-1-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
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

uvc_function_unbind() destroys the kthread worker and the workqueue as
soon as it has unregistered the video device. That does not wait for an
ioctl that is already running, so VIDIOC_STREAMON can queue work on them
when they are gone. With a delay added to the allocation of the requests:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000004: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000020-0x0000000000000027]
  Call Trace:
   _raw_spin_lock_irqsave+0x43/0x60
   kthread_queue_work+0x2f/0x120
   uvcg_video_enable+0xd73/0x1040
   uvc_v4l2_streamon+0x70/0xe0
   __video_do_ioctl+0x64f/0x910

The next patch also needs the worker when the application closes the
device after that: uvcg_video_disable() then cancels the hw_submit work.

Destroy them when the video device has been released, that is when the
last file has been closed.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 08fd3f66a95f ("usb: gadget: uvc: refactor video cleanup into uvcg_video_deinit()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/f_uvc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5db5..ea4015baab4b8 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -1050,7 +1050,6 @@ static void uvc_function_unbind(struct usb_configuration *c,
 
 	device_remove_file(&uvc->vdev.dev, &dev_attr_function_name);
 	video_unregister_device(&uvc->vdev);
-	uvcg_video_deinit(video);
 	v4l2_device_unregister(&uvc->v4l2_dev);
 
 	scoped_guard(mutex, &uvc->lock)
@@ -1072,6 +1071,9 @@ static void uvc_function_unbind(struct usb_configuration *c,
 	wait_for_completion(&vdev_release_done);
 	uvc->vdev_release_done = NULL;
 
+	/* No ioctl or close can use the workers any more. */
+	uvcg_video_deinit(video);
+
 	usb_ep_free_request(cdev->gadget->ep0, uvc->control_req);
 	uvc->control_req = NULL;
 	kfree(uvc->control_buf);
-- 
2.53.0

