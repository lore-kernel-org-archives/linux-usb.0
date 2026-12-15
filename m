Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296791;
	b=C8TRNvvLx6BuNHXWIQU3SoMdYMLidQWdH0ePE9P6ij+1+Xqn6QeBpCFgoroEK0Ubvr8B
	 RPX/HPqGykgwWqD+ZE9WVBNogkFBHbTwKglBabUwy8mEY4cTatyIhkwdrzn0w8SkTUC8k
	 ijKbU9knwwqvS7lfeOkq0W8VGqyecGd9FlOmrENV62MRenb1iKdba2eiQz1qw/U4v9pkq
	 7yOZ8Ud5ECDWZ8vVMjeFHrfe4fbBZERIeyzll86iJ1rKgEcymwUxJQsvC4kExy+BYW50Z
	 mr8FsP275e4fgiDJUlgSayLGQWVkkTf0T20uqAYwFNs3KCqy2b3fWeuRPYr6yxFSrMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rI2QClqYrn4FYp9sfpYVUxsh6aLlvhxGB5S/FmZVhF4=;
	b=d13WVmvNZL9Ns3/FRD8WYGKYh1XcgXZnCcekpnzIe4gI5cbiwfhErp3sw1iP9z+0s0AB
	 2tOfhzHBDt8LSHzMREBljTr3x7SoCDG6PmXs0DqUXrSdEvWh95q9XfvUPtouGl0aeqEFC
	 ccjMr6LzfMxZH0+ZdppmsPl2ImUFfMxmSnP5eMZRDlj6MOPVj3hyV7WDw6+iG+3vJcmvO
	 nm9/ow+2pnkqo1ZgqtblfR8f1rHQOlUIIQ2ASg9Nk7muelluw0HXJebwdb1kq0Am1vcIL
	 rmGJBKxjseq+8Gq6KaQSgUkmspE04zmAK7zSlGT++UgeoO3an4EjJlzuHAx4mLqxDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKz2zx58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4B5606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKz2zx58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C7741F01564;
	Tue, 15 Dec 2026 01:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797296790;
	bh=rI2QClqYrn4FYp9sfpYVUxsh6aLlvhxGB5S/FmZVhF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PKz2zx58+C8UNikX2HmdFg7swf51mMNmC6IX/lwZ/tPmyr/x16aTLfBcj8xSH5bWe
	 XW/+eBqWx9/F+dIForQmKM7weg5wZs0jWoiMz5msmMfUaTCSAgwioOKx5JH8y91RGV
	 WdZ6haVVAAHhXiI5YVXt9xdPsZd5XMc5Z92TvJ2NbIVxP1Aa5QiTovUYwL+P9kKxaM
	 rI3mZHuIyTDklXNJAVTQZXt6M79YjBZhjucM5pZO/KXv14h6S9i8s1d3Ig17OgaNLM
	 lA8Rvdvte0VGYp2pM1pIMfIuGgRyjjzF1enzRxR+bfVRwd3PrNwxb3tLgqNQso5EQu
	 AlUmPV063EHzg==
Message-ID: <sashiko-outbox-269738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit
 tasks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261215010028.65069-1-tkdkei@outlook.jp>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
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
Date: Tue, 15 Dec 2026 01:06:29 +0000

> UVCIOC_SEND_RESPONSE uses ioctl type 'U'. When a 32-bit task calls it on
> a 64-bit kernel, v4l2_compat_ioctl32() forwards the command to the
> driver's compat_ioctl32 callback. The UVC gadget has no such callback,
> so the ioctl fails with -ENOTTY and userspace cannot answer control
> requests.
>=20
> Add a compat callback for UVCIOC_SEND_RESPONSE. struct uvc_request_data
> contains a 32-bit length and a 60-byte array, so it has the same
> 64-byte layout in both ABIs. The ioctl command value is therefore
> unchanged, and the compat pointer can be passed to video_ioctl2().
>=20
> On a Raspberry Pi Compute Module 4 (dwc2) with an arm64 kernel, a
> 32-bit uvc-gadget process answered a Linux host's GET_CUR request. A
> 32-bit call with an invalid pointer returned -ENOTTY before the change
> and -EFAULT afterward.
>=20
> Fixes: cdda479f15cd ("USB gadget: video class function driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215010028.6506=
9-1-tkdkei@outlook.jp?part=3D1
