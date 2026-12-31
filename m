Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682657;
	b=SKJ7iQ4/CqWavqdwGWPCQpi+eEkg0Yfh8INaS1BDCQXEAE8eoImbu3mjcZtXxfDpt0EK
	 9D3H4ot/HVJSgdaThQdL1w8D202V0g/3NNdPvxIZ/gKBkx6zVR89zjX0XWq16CQoyG4ym
	 sl9rEeXknlWK0pJpHrewtGoQL2kcosStl5DpOM/Wv9Q8R/d8ROT2CdUcDpy1xmzl2oRDe
	 rBw0EzQa7mCF6SVzEFccpU6Lo/IN5cBTU+s5On8yYmYUKhplwLecPiBDlfDHg516Ar966
	 K6vL+mDrSWTwnhA936PxNqnUz8NsLnM6b5c9X6iv9ZpjHa8TV330bW3zCb2WG8SqTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lbE4g6NW/SBLykF/4tKCAbRYcV9g0UY40c3rZyVhKj4=;
	b=k9XxRvgPdWGg/J7Xf9sL2yknogZhm7juUg5GJWxmUU94Or7jWLxFVT9tvEIt63NITI/f
	 NF2Pfk9mhlOMRtmuHDqGDdZtWhmqWEiiFl//N8L7xJCmaSGHqLFDNmmUbHtFW3u0O3/pj
	 6iR8a0ZoSt5efqxMsI09lIeorCSl5rfKn4W4W1W8AkL1T9gW66kZvktcKoqSAuKCJcteR
	 BSk6i6DVbY9SDbU0Wj/DMkaiCjwGmBIKLypJ+/G7Pz/3w5/RgMludo1NB1khKk31KCsH2
	 bp/ins2GS7xh20Ipq6aWjdurJ+JnvkvyNxfh8n595BDi1Hs1XpFGPLuNQfNBSqKqkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRHgl0xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90ED606A31F;
	Thu, 31 Dec 2026 02:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRHgl0xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50511F000DA;
	Thu, 31 Dec 2026 02:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682657;
	bh=lbE4g6NW/SBLykF/4tKCAbRYcV9g0UY40c3rZyVhKj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LRHgl0xutCgPtUAqny9bT81gW60wNedjOWxsozqG4eMNc1NUMy08N0+5BWo7HyIuS
	 gJD7F9ZND65Nin/UoYlhukKVpU0EHS49YOKI3tf4IhLI35gouNBqRqEhWiZL3UySku
	 u9Helb7q2KgumD5ZDi5dJbpfrb9b7JEdgDKQswN79Kct7P2GUiK0lB9akFjwG50WK+
	 G3ObxRuzk/8SUuF7T36X0G9aDvJNKLc3yGzPzo/DaMGA7wJEUzM5pWhwMldTLGgtEc
	 BXifKDn+kRIH5ruHP8ISR/yv59f8JC+84TfdTwOlJzJTARUH+JZQnuRrc0k3ZCycvA
	 iw/UQuACLg/WQ==
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 3/4] usb: dwc3: gadget: fix the return value when an isoc start fails
Date: Wed, 30 Dec 2026 21:04:15 -0500
Message-ID: <20261231020415.325942-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293066@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org> <20261230161227.2525169-4-sashal@kernel.org> <sashiko-outbox-293066@kernel.org>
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

On Wed, Dec 30, 2026 at 04:27:24PM +0000, sashiko-bot@kernel.org wrote:
> DWC3_EP_PENDING_REQUEST stays set until endpoint disable. After an
> isochronous transfer stops, an earlier request R1 queued while
> DWC3_EP_END_TRANSFER_PENDING is set stays on dep->pending_list because
> dwc3_gadget_endpoint_command_complete() does not kick isoc endpoints.
>
> When req is then queued, dwc3_prepare_trbs() maps dep->pending_list in FIFO
> order starting with R1. If R1 fails DMA mapping with -EFAULT, this removes
> and rejects req instead, leaving R1 stuck at the head of dep->pending_list
> holding its runtime PM reference and breaking every later queue.
>
> If R1 maps and moves to dep->started_list before req fails mapping,
> __dwc3_gadget_kick_transfer() returns -EFAULT without starting the transfer.
> Removing req strands R1 on dep->started_list with DWC3_EP_TRANSFER_STARTED
> clear, so dwc3_gadget_ep_dequeue() cannot stop or clean it up.

req is the right one to remove. The error is the return value of its own
usb_ep_queue(), so its function driver takes it back. R1 was accepted with
0 earlier, so dwc3 has to keep it.

R1 ends up on the same list without this patch, and the next
usb_ep_queue() or XferNotReady tries again to start it. That fails again if
the mapping still fails, and dwc3_gadget_ep_dequeue() can't clean up a
started request while no transfer runs, but neither is new.

-- 
Thanks,
Sasha
