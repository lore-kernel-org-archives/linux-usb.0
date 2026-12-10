Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921832;
	b=BwpWU2Lu7NZJT2wGQQcb3pZq4Euj3GEUlNUINGFFQ1exuH5wz7TMHsAwdQzertippwlw
	 QF/nu+wVJMrvgCq8ckLz5MYvwmEdyl4aodqFU+/t6D86FH123Exbv3RdUBH0R3eaweUN4
	 7qBwRae+IK1O1H8uBU5E3nPzrAhjVO7XWALHCIRLMr1ANitcA9nnkRYuHdt6kfxsSDc/a
	 RqQmRp4PpLMiy0pEBHINm/JZfDWAdKnowkeRq+558ArKe28s1F0dUmdLL+QN6Xl6igfH0
	 2SOspuB0G0JSC1A4X/39JmBlG7CpY2YBCF0b9Em31tYO2CW+SS4emirNXCbmuSs4LNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F67yzr3dcsaLE1t2X1uOKlbu7pnjFynR57onrhBrsSc=;
	b=wmfV7eYoz6uyUZNFviE3uPbdFwAVnKJ7/f6yRc+szP/gTIpsR2RG63TAQgqwzb9kmpGh
	 iVwOfs1KrEaNseKAxEj7w+fAejsGY9ulTWsYf6DY13yCK3K036DJMp/lCzzvRQV9Ty4mV
	 deVg9iBQfKI7y9UzOaAfR0zSryxP62vcARM7H9ftSAk3tNY75vTIadTkls9wkYnXhgIVr
	 Yx/64p0OR47o/0sGJ/JRyfYYU5jU8JzK4XTCsf9Ui+9G84GNe3WYFlsRQDTiZk1VW+pNE
	 jwI/pdVkMSlP242CKN3IsV0LkIfbRA+U97jnzOB6YRm5v+GNosdV+ZGIYCMZhVxUnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddaNkQOS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3317606A329
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddaNkQOS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9161F0092B;
	Thu, 10 Dec 2026 16:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921832;
	bh=F67yzr3dcsaLE1t2X1uOKlbu7pnjFynR57onrhBrsSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ddaNkQOSKoNz4Lu+tkQj7aBI/jgZvXYmyFcvhaJHkAEl3mK9r9ReCVmvzR9eFqOBE
	 ZqaFP5VerWuMZ70H6uMVEEbxBmC8fwMCp/WkObE2DPGugkHdJ9R8rNF5ajhB5NKBjU
	 HDs/+70tFiKVpegogMajsE/pDugtkfXz1Z21bzXuoculvb0o/8aC8yEv1OWoEm+b4n
	 N79UjX3BtIAumz1GgQkcBuwijVu9xEq9K2u4TCv9kAhIRg+XVd0o4jmBGwyDiX/qKh
	 ZsdNZK8I0sF8HLTVuzQ3k82hSjhDcUli8hvwndTNuGdb2bRizso8YmjLutK3TCiWe+
	 eMNNF4YgVJtbg==
Message-ID: <sashiko-outbox-261687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind
 RX error cooldown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chinmay Singhania" <chinmay.singhania@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210164524.16269-1-chinmay.singhania@gmail.com>
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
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
Date: Thu, 10 Dec 2026 16:57:10 +0000

> Commit 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism") merged
> acm->work into the single delayed work acm->dwork so that RX stall
> recovery, RX error cooldown (HZ / 2), and TX TTY wakeups all share
> acm->dwork.
>=20
> When a bulk-IN URB completes with -EPROTO or -EOVERFLOW,
> acm_read_bulk_callback() schedules acm->dwork with a delay of HZ / 2
> (500 ms).  If a bulk-OUT URB completes while that cooldown timer is
> pending, acm_write_bulk() sets EVENT_TTY_WAKEUP and calls
> schedule_delayed_work(&acm->dwork, 0).  Because WORK_STRUCT_PENDING_BIT
> is already set on acm->dwork, queue_delayed_work_on() is a no-op and
> leaves the 500 ms timer unchanged, stalling tty_port_tty_wakeup() for up
> to 500 ms.
>=20
> Because acm_tty_chars_in_buffer() returns
> [ ... ]
>   usb_autopm_put_interface_no_suspend().
>=20
> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210164524.1626=
9-1-chinmay.singhania@gmail.com?part=3D1
