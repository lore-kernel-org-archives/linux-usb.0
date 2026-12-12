Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065476;
	b=4TzlRXjj1ISSLD6fBhss0PgRh4LHNd0WX8OS1DgWa1HmjOCSltaD31Fp+SvCn3pOWaBq
	 mF9X91apDmPIRzXnIFSX6qy8iSl8sX8+8tf3ytXvnteVi2zT+ogkf3jIA+ciA6K869Ryf
	 70qEfeOT5m0ij5kL7tk3Vn78FjtU6TcaFi2Z4HatZ+eLll8IDjb+D4U+TQrUrYPqur6qo
	 Or+wAB816JZMlsJU+Lu3QSNFnj095cd5A0n9xqPbU9SJPwLGNniyF+Yf3skajWlskMTXk
	 UXqCkULDVzNi7dNJA9FKn+yIu0ZEQINVygXqF9JIzlYgF10EmIWWE+h+INXiV8JahVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NLac6hkp61qO1HQ4KcWzXc9ZWZ76fTc2o8bn5vLF4t8=;
	b=1HEMZ2JG3uypkmKqE2WhDL5TunpuoRrxef+3KEFYwqV2Cg53KnjtJx8o/q/k2Rq3MSk/
	 +sqrSgyXxgJlnb1ATC5KNJcn5cRvZmZywh3ZAigZEsCKIuJ+wk6/NznxX0SbNZQegasb3
	 z1yESurB1qLu4NwkxJUE1sCgOkHgSkscWLRVxK3qVYcRuxQmG1a8abxMriLK5ArLUpMQ7
	 4Gz/pKNT1OOgS9eB0TWJWwB+rUBYrodzwT10a+nz7ihq1R+0v8ntjzEAA9Rp9snC83v7B
	 2S7BBIhLDuD7lFeiEk5GOGzfAr/wW08N1MjDYtE/MkGm1DwlgG0gQVMb5qlhJktXiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7jqSSp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9584E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7jqSSp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415361F01562;
	Sat, 12 Dec 2026 08:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065476;
	bh=NLac6hkp61qO1HQ4KcWzXc9ZWZ76fTc2o8bn5vLF4t8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T7jqSSp0osMMmscYrIqLn+rNEjPGhZY8D0zeJa/Qj3COmD6NyjgywbFElvaUqCX7U
	 HRNB6u47BahAG2ryNnxfk36O5Pdn0gxK37CmMO7So5RHlv19/qZkpJDUyN6Q3J+G3t
	 67YABmhp8zzUV6Ky61urj6+mv959pPpZrYJe3k5if0PsnNjCNUXPmpHDooY09K0DdF
	 pk9CiHuJallg+Xf9ZIH2tqIrXR7HxgodvRf12KS8tei8cquhYMVtjb+2PX8youe5uE
	 cIfuLd+8zu/dsQdfnGwDofzkjKtY2mGYiAOBISF92sPIXHwaiL6VQknYGmGym/C2L2
	 P131HoGYG9+SQ==
Message-ID: <sashiko-outbox-265243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] usbip: vhci: give back unsent URBs locally on
 unlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212083057.24-4-shxzhaosr@163.com>
References: <20261212083057.24-1-shxzhaosr@163.com>
 <20261212083057.24-4-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 08:51:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usbip: vhci: re-introduced pr_info() with %p under IRQ-off
  lock on dequeue
--

commit 0251a43f5c0821f4188b88fc3eaba7cfb53c0f71
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: give back unsent URBs locally on unlink

This commit updates vhci_urb_dequeue() to give back unsent or failed
URBs locally instead of queueing a CMD_UNLINK, and reads urb->hcpriv
under vdev->priv_lock after looking up vdev by port number.

> diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
> index b792be2ce0606..b4f2b168ac34a 100644
> --- a/drivers/usb/usbip/vhci_hcd.c
> +++ b/drivers/usb/usbip/vhci_hcd.c
> @@ -896,87 +896,90 @@ static int vhci_urb_dequeue(struct usb_hcd *hcd, st=
ruct urb *urb, int status)
[ ... ]
>  	spin_lock_irqsave(&vhci->lock, flags);
> +	spin_lock(&vdev->priv_lock);
[ ... ]
> -	if (!vdev->ud.tcp_socket) {
> -		/* tcp connection is closed */
> -		spin_lock(&vdev->priv_lock);
> +	if (!vdev->ud.tcp_socket || priv->state =3D=3D VHCI_PRIV_QUEUED ||
> +	    priv->state =3D=3D VHCI_PRIV_TX_FAILED) {
> +		/*
> +		 * The peer has not received this CMD_SUBMIT and never will,
> +		 * and vhci_tx is not using the request: give the URB back
> +		 * here.  Queueing a CMD_UNLINK instead could put it on the
> +		 * wire ahead of the CMD_SUBMIT it refers to.
> +		 */
> +		if (!vdev->ud.tcp_socket)
> +			pr_info("device %p seems to be disconnected\n", vdev);

[Severity: Medium]
Was re-introducing this pr_info() with %p intentional?  Commit
8272d099d05f ("usbip: vhci: stop printing kernel pointer addresses in
messages") explicitly removed this message from vhci_urb_dequeue().

During disconnect, vhci_shutdown_connection() clears vdev->ud.tcp_socket
before calling rh_port_disconnect(), so usb_hcd_flush_endpoint() invokes
vhci_urb_dequeue() for every pending URB.  An unratelimited pr_info()
under vhci->lock with IRQs disabled can flood dmesg and stall other
active VHCI ports sharing struct vhci on slow consoles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083057.24-1=
-shxzhaosr@163.com?part=3D3
