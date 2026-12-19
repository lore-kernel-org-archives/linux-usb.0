Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676826;
	b=FfW6NjBMvAVmg5JnLkKFdTj0svyg41dUjrPwtHD0tQOMKfCpnsWwt2+ZDzkj7dxAubS+
	 jb7mttpjBYaaNrjYmt8CsUedO6S0aRgg94sUuhKqeGVD0816KluEVIhj+73lEG3kzKYSJ
	 FhmICWCnJRkuAHTna+FLXLg9YB5y1ZbGCl/sbilm44kPoW5vlitcGQh2iwtcn4t2RP9PB
	 wSOtwo2Ok2diF3k8TcSw4U0WlRUivULUZZxHnPxqoAm2EVCG5AwFFI17OJWbqDav+HH+L
	 riMOoQLGGwtP04og9Pq6q9omQwuwMZqEXh3T9s7sCQMRpIefK1f/aGNK/1PyJuxu/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EGlrYisUlXC9GGMHTr1RTZqNaCJcLrl3ktG0lrErZdI=;
	b=zGRo7iQBSWe3QxNX/+CYWTe6ovZxP5m9ADsTvr6r6v0YVW1WnTr6PFr8j13zXSsqQ3cy
	 7gKYVBz8qgyQM5MfVUAYzhwV8v9KodO/suIA1wN+uuPHeYI7ndVX68jR6vdcVYbMmJKvg
	 6DkIQw8S0n+yu0foZsS+FAHT2ER0xk1zY428i3ApQsqnAX1Wnp1NXMtiUBbBjTHojL8dc
	 dGjESINmm4B37wXcy03mGoKLc+fTdb3U4M09Ww5cj2d/wcYGC2GwqM7xpLaTPgy1AhnuS
	 PyyowSufTFFB3mc23sI+73WKqeT3SL0sHN2zJla9lku68OZhzVcxnqrgOsQ1juN5I4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFtbiDaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E778B606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 10:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFtbiDaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4811F000D9;
	Sat, 19 Dec 2026 10:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676825;
	bh=EGlrYisUlXC9GGMHTr1RTZqNaCJcLrl3ktG0lrErZdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eFtbiDaAyOyudO0G900VMVLa9xAknka/9WBvQlb1AWyvtxXG+6Z4lyO1aim3hu4MA
	 z8uTtqHttL69TK3qJu/oJzXUBq1IuOAyAKilGiI4LOa4/NtbXdaqVUDBLGhHcOOv1Z
	 xbDRbkd1umEXkePRNMjiRCvYujhOr0FM5kmggIUusfeTCOVWIl/G2VAN/mjH5U9yM4
	 25eW5grLfEUTtzVh31U4l8ghIwUb2mofqP+MG5+FxsU7EttZO+fn48X5cnOjiSNMoi
	 9vyIcp9AQNOse5Cppjhv3HlrA/XRAyMIssP1PihZ4TIRU3+/YdGqd8HJbHyV68I9r8
	 kc0PJk4VWqphQ==
Message-ID: <sashiko-outbox-279348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: clear current_rx_req on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219-gadget-printer-double-free-v1-1-2c32a4311815@kernel.org>
References: <20261219-gadget-printer-double-free-v1-1-2c32a4311815@kernel.org>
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
Date: Sat, 19 Dec 2026 10:40:24 +0000

> When a partial read() on the printer gadget character device leaves
> unread data in an RX request, printer_read() saves dev->current_rx_req,
> dev->current_rx_bytes, and dev->current_rx_buf on struct printer_dev.
>=20
> In printer_func_unbind(), dev->current_rx_req is freed via
> printer_req_free(), but dev->current_rx_req, dev->current_rx_bytes and
> dev->current_rx_buf are not cleared. Because ConfigFS reuses the same
> struct usb_function across UDC unbind and rebind cycles, those fields
> remain dangling after rebind:
>=20
> - A subsequent unbind frees dev->current_rx_req and its buffer again,
>   causing a double-free.
> - A subsequent printer_read() or printer_soft_reset() accesses the freed
>   buffer and re-adds the freed usb_request to dev->rx_reqs, causing a
>   use-after-free.
>=20
> Clear dev->current_rx_req, dev->current_rx_bytes and dev->current_fx_buf
> after freeing dev->current_rx_req in printer_func_unbind(), matching
> printer_soft_reset().
>=20
> Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function int=
erface with backward compatibility")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-gadget-pri=
nter-double-free-v1-1-2c32a4311815@kernel.org?part=3D1
