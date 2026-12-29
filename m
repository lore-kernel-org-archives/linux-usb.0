Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555669;
	b=H/Cs+iWk82N10rFzAzOhrxfD6Q3jBevc4PGgnhWk8bsIix6Gt09jRdA908HjcLjb78m/
	 ANVgzjhsH90bUtg/OvMb92X2tvY+vgTgS5T5dqJDM6G5piwEeCczh1VU/5kXFz6KjDPaA
	 mcWRwPCO7lJG7YVoA6SnxS2onRXNLXY2H9Yi3p5ZOA8MBfr6uNODOq4yBnVt0LwJyCg+g
	 m9rcOSuR7YPmlSFOTkz1Nn/Q7Ll0TyK+oAMTvZYW+QZnEGwWlmlypGHVKJ6uRoaPeB9YK
	 2azlctfczKFB2HQzqKyRnCLVK09RAb6FLlNaRXtX75mqavzBptlWlKgTSCqyFeHiqaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555669;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1wL0ffVvTG3lNI0MqyUTvAlhR5ppHtwRvt/UlvfPQAk=;
	b=IHn9gn5gfWd/hECUO3AGVoXa37zqzAAPOzIBPHZ8iPuNW4h1jZEI1YOfPUlP+OG1g53n
	 JSM8h7ziPHLKQ0D7w+vGZYP/t4cT3ydvNmMFQLdoUcDrMlej+8zpt7wWAaKPxVvd8Ngtn
	 w/+UweLBfM8/4nfgHop7RB35Q/5FWv7je1kiZKGaS+CF+zlgkhsRS6OqwZTuijTIN86YB
	 IvL7vUp3pGuZYnn5sIFOyMA7UfwithWGeWUFnfmdIK6GdzrjPt50Yt8FuulQzQ+vG+2F1
	 WFB6Nryk5sijf5Hm5KBkwL/2qyI+LN5tltfywDztH836xQh/UHEMUDnKadrCnAIbx0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLGPutSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3336606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 14:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLGPutSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8D91F000DA;
	Tue, 29 Dec 2026 14:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555669;
	bh=1wL0ffVvTG3lNI0MqyUTvAlhR5ppHtwRvt/UlvfPQAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLGPutSV84Ae0PuXJcblhb/dSSTqez4UJvtaMcEsTe7p4TRaDTqTjnJHpqC/VLWdE
	 Lf5OCoDcs+nh5gt0DNoJ/JnxatLJS1rfFcr3Mv+PVp6NRxOWs5lgqe04kqizec/+8c
	 o7xq2WjHQzUhLnvAOkeTPCL6sK7vkGR6p2biV4kW24JWVPJRS64St9itl9tktBCrRQ
	 9oEREUMyUXy6GXb6BykANCviJfRDiaY5S2K/z3pv0LvZRwwfAsOw69GH4xDpmOtCxb
	 tnzdaQtIZlQSIk1S+X0aClnOpfF25qwaqpDdljfy5/jrQERxuPwrqqjWkf55hK7+Re
	 HnTy0VpfC4KEQ==
Message-ID: <sashiko-outbox-291661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: uvc: do not make configfs attributes
 world-writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229-usb-uvc-configfs-perm-v2-1-c2dec0c803ae@jamessawyer.co.uk>
References: <20261229-usb-uvc-configfs-perm-v2-1-c2dec0c803ae@jamessawyer.co.uk>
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
Date: Tue, 29 Dec 2026 14:47:49 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> Commit 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs
> attributes") restored write access to the UVC_ATTR() attributes with
> S_IWUGO instead of S_IWUSR, so every one of them has been mode 0666
> since. configfs directories are 0755, so any local user can rewrite the
> descriptors of a UVC function that root has set up but not yet bound:
> the control header, the processing unit, camera and output terminal
> fields, and the format, frame and color matching attributes. The host
> sees the result the next time the gadget is bound.
>=20
> For example, on a stock 7.0 kernel with a uvc.0 function created by
> root:
>=20
>   $ cd .../uvc.0/control/terminal/camera/default
>   $ sudo -u nobody sh -c 'echo 0 > bmControls'; cat bmControls
>   0 0 0
>=20
> Use 0644, which matches CONFIGFS_ATTR() and every other configfs
> attribute in the tree. sysfs rejects other-writable attributes at
> build time with VERIFY_OCTAL_PERMISSIONS().
>=20
> Fixes: 27681abc4295 ("usb: gadget: uvc: fix permissions of configfs attri=
butes")
> Cc: stable@vger.kernel.org
> Tested-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> Reviewed-by: Keisuke Tsukuda <tkdkei@outlook.jp>
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-usb-uvc-co=
nfigfs-perm-v2-1-c2dec0c803ae@jamessawyer.co.uk?part=3D1
