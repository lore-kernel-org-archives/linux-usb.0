Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228239;
	b=Y/0NNZhQVLJJ9fw4cNBPlVS6ge9ZqwxTR0q422dWKXwhbnjv4SGQMunW+W1mEzz9HG9X
	 XqigX2S5Tv0Rtfjq9KvXvvcKTTaSNCoU4fmh8gS9ZBAaYMJyz1OubTdMd4kE+2JJ0jdwl
	 k9AQS1l2p4Q8U6z21Z8CiPjNdAJO/zqqJOmHA9Kv/g6uAy78zljFq9j1hNZ2aVhty0Xxa
	 B7dxSBU8OaaIoMOpgDGL3tnpZMYca1eQ2q1I+RdM/Wn3sgmcQ9kSAOCpikeme+iPs7LIO
	 Oe66n4cUWRnEvQlzJxNNxMIo1fEhMsn+3NKo2xjjsmTHko33N/cQ0D7YLvC4tK3OZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BOoRr45ecD6E+0nc8ueuXcWJxCsi3KMBRLXMRQK2cB4=;
	b=uLvhaVqISNXZaa4yInIE+ZCRUuxEBvm15fqkgrePtA5UMhWjzhbAJsguG4h1ziXijXHt
	 ZDwCIpY9Q6RyeTsZgGyUGEDhowYOBf/wfasiKHj70BPiEIozosj8vGHYOoPOJ4MrBkgUq
	 /TfQP+JS2BtbhL9yH8x4cp/ouzeyhOhrO4s2FpveICxyeBFO+OiZYHs7Dd5ZB9D/+XD77
	 VWYC6sFOXqcUu3T973fQu8ZrdbO7apWbf/2LKoWo0C6yKECUVEWTHvwzoa2oAlJ3tobhk
	 IBcbhkMnG5U+b8i3C1+iTe8q/laQ4nSSZwve3upvB3oUZTzGDga0GaM27jfkRgwV9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwZKAOGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBFD606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwZKAOGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6B81F000D9;
	Fri, 25 Dec 2026 19:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228239;
	bh=BOoRr45ecD6E+0nc8ueuXcWJxCsi3KMBRLXMRQK2cB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EwZKAOGX4m1psTJjGFKqC+G3PhYnB6PUZ6CDP7pIVfjWF5tkmsSmpGL2EtpImJTED
	 pcPGves43Wg43Lh+V7LKi77osOGcKTWIr+UThjXL867jz+yeAbj7qMp+Y2uaml8UN9
	 XxRif3EKjmMMr0POUL0OzI6JIc81tlY6luO/UlBOOaJYYEImlbdzxSSHas2vGMeWvu
	 UIzujBCk/lnck7kAjT6y8KqMhJ1X2SwueqkAqiCWDjtL+7J3m2g4/R6mrgpP9A3kh0
	 sZ/o17fBklNMfmnSjlsW9ZdBGOSEkVwlLiSFcGKAVoDC4R317mOpwUOdqevXBoV/P7
	 E5+TIccARiJQA==
Message-ID: <sashiko-outbox-288412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] usb: gadget: f_printer: clear the receive
 request that unbind frees
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798224336.8387-4-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
 <1798224336.8387-4-zeroxjacks@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 19:50:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_printer: missing Fixes trailer referencing commit
  b26394bd567e
--

commit b8be7fffb4163b8ef2b2f3d90f539d7829c6c9b7
Author: Ibrahim Zain <zeroxjacks@gmail.com>

> usb: gadget: f_printer: clear the receive request that unbind frees
>
> printer_func_unbind() frees dev->current_rx_req but leaves the pointer,
> dev->current_rx_bytes and dev->current_rx_buf in the printer_dev, and
> configfs keeps that structure across an unbind for the next bind.  A
> read that stops with data left in the buffer, on a short copy or at the
> end of the loop, leaves all three set, so the first read after a rebind
> takes the freed request and the stale count, finds data that no longer
> exists, and copies to userspace from the freed buffer before adding the
> freed request to rx_reqs.
>
> Clear all three where the request is freed, under dev->lock as
> printer_read() reads them.
>
> This defect is older than the series; it is here because the teardown
> that the previous commits change is the same one.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

[Severity: Low]
This fixes a use-after-free introduced when printer_func_unbind() was
decoupled from freeing struct printer_dev without clearing current_rx_req,
current_rx_bytes, and current_rx_buf.  Should this include:

  Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function int=
erface with backward compatibility")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798224336.9820-1-z=
eroxjacks@gmail.com?part=3D3
