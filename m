Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647150;
	b=05D2ABbcKBUGjcf7g5yGT0bc1ThnHMbpyKACx7r6RMj6DMjwIccQPlSYzpxvxzJJUeJR
	 eTS+VsymbtpabGkKI+aQGoBlrQfoboUEe0SG0r/Dh/ZgKcR92f6RxvLrHvc1SReJaSlfP
	 KAYC16Kmb6AziRIV6nC0HPZ48d7AKNUQbB86foKCbU1XNP1SYQI8vjmoRugQChIrCx8Vz
	 8cSxxXck8pnQDMh+zByw09a2AvqojmkH479+1hyj3OSEEfxf+ZakmhjQ2tXdxoa4616ha
	 iCThPeDZOXX+Hc0QDEIOXrP9h65SRzi3vtunHF74+mur1Nv8iIHB7ksNuQVCEN1Luqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gw/wH7GTRQcnEZzceWfWs1aWvmvUvwyZ6opKwg4mjGY=;
	b=wEDnL59hJupBgH0cB4EkZnaXfTklm5ER/aHD2IUGA4idv+G+j3u9UQ9gEJK27XXr6qN5
	 FVoWVn7k4YrGzrG8H6GGxrbp0/hIQdHs6TMPJ9JVaPPRwRcCvfK7ZQG/o9LgtwSSInkDB
	 MQ6GTSFayoPYTjSAtDYetIe1mUolHYqwY3e4uq79XOIylO6jwv/dA+wHbxx2kU6zst6R5
	 QoyqdV6fZC1Vz3Gvr4t9Rzl5U3RQOo+rekLH6bu+Uh1M4xM+e50MdCie9e2fD3CS0eQdd
	 WAmjQR09vP6wXkayiIzSM2la/euKhtzAfRXxVobclRJq8EYnlUXp2W3wdb04QSypEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1Hq0EFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE31B606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1Hq0EFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38821F000D9;
	Wed, 30 Dec 2026 16:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647149;
	bh=Gw/wH7GTRQcnEZzceWfWs1aWvmvUvwyZ6opKwg4mjGY=;
	h=From:To:Cc:Subject:Date;
	b=S1Hq0EFr4Bk0qPmD/8CIeEBwlZOwv6zEsU3163Sc9/wMmKzrJ06/ETIBMYnstU1/1
	 AxiI76TTspamhMtoc9SoGJScG8folVgrsJhKgF2j8URZcMurxexV4074wTf6zLLSWC
	 y7mybdsrCk1wMmvr8ucNxiiqwu69GkSzzuQiHDTJk2lqNpMFay5xvyRmf4XTsqM49s
	 S8VvWMEUG8CDlr3uyBxpbSZmtPYdJdLNs8aY0kw71+E3C3/iSJNF8mSczKk2a53RVF
	 eGhkccIQy+5OiOrN/CZlk0m8aMEH3gsNiHdJRl3yU1DWFmZUqxb6BWwmEakTzLUd8f
	 k5EuG6wsxeC0Q==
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
Subject: [PATCH 0/4] usb: gadget: uvc: fix a deadlock and two races of the workers
Date: Wed, 30 Dec 2026 11:12:23 -0500
Message-ID: <20261230161227.2525169-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The UVC gadget cannot stream on a UDC that gives a request back from
within usb_ep_queue() (udc-xilinx, at91_udc, renesas_usbhs and others):
the UVCG kthread deadlocks on video->req_lock. Patch 4 drops the lock
around the call, and needs the other three:

 - Patch 1 keeps the workers until the last user of the video device is
   gone. Today a running VIDIOC_STREAMON can use them after they have been
   destroyed.

 - Patch 2 makes uvcg_video_disable() wait for the hw_submit work. Today
   the work of an old stream can corrupt the request lists of the next.

 - Patch 3 is for dwc3. When a Start Transfer command fails, dwc3 can
   give the request back from within usb_ep_queue(), which led to a
   similar deadlock in 2023 [1], and it returns the error as well. With
   patch 4 alone that would corrupt a list. A failed DMA mapping can
   already cause a use-after-free.

With patch 4 a request can be freed before usb_ep_queue() has returned.
The gadget core then reads it for its trace event; [2] fixes that and
should go in first, also in stable. Patch 1 has no stable tag because no
stable tree has the commit it fixes.

Not fixed here: pch_udc and r8a66597-udc give every zero-length request
back at once while their queue is empty, so the UVCG kthread no longer
deadlocks on them but spins while it has no video data. The same can
happen on dwc3 if Start Transfer keeps failing and gives the requests
back.

Tested in VMs with KASAN and lockdep: with udc-xilinx and dwc3, with
memory in place of their registers and the hardware played by software,
and with an out-of-tree module that is a UDC itself. Failures of Start
Transfer and of the DMA mapping were injected for dwc3. Nothing was tested
on real hardware.

[1] https://lore.kernel.org/r/20231108114848.794045-1-khtsai@google.com
[2] https://lore.kernel.org/r/20261230134425.2400344-1-sashal@kernel.org

Sasha Levin (4):
  usb: gadget: uvc: destroy the workers when the last user is gone
  usb: gadget: uvc: stop the hw_submit work when the stream is disabled
  usb: dwc3: gadget: fix the return value when an isoc start fails
  usb: gadget: uvc: drop req_lock around usb_ep_queue()

 drivers/usb/dwc3/gadget.c               | 15 +++++++-
 drivers/usb/gadget/function/f_uvc.c     |  4 ++-
 drivers/usb/gadget/function/uvc_video.c | 47 +++++++++++++++++++------
 3 files changed, 53 insertions(+), 13 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

