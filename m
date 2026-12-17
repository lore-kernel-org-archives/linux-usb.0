Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488015;
	b=m6NSFbEiTAs2N1kunNxp+VFwql/Jj1cs50rG27Dg+8sR+yUfyAX3IkWpyXvDAVvNUanm
	 gczcsLZdo+GcDT0m4FaVJtPvysp5cKVUzRtp6Yx+OuhAFn/37bJRUtPTX7VmVer0iCc1/
	 2VrNg2e18pWpvwQ/8AdJwzIv7Va8wgTCfnjoSsyYBZ7olXQXu53hxWORXB/tD4IudAEw+
	 ASMv7f9Nx+RamYHUN8oqDQojh+OM+eaEhGec9WTIkCUrg7sVmKpGcyo3tbYzhPikensw3
	 yU/HURxl8eY6/PgAC+nRr0WNRZdRkm59vKBL8M/KnNjhnjQYJX+rPYaNK9/fDTlWqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DmFLUlPeDPwGWHUUnrWBE44WbwckMkUqp9LtVjJ7Gc4=;
	b=uk0/ZYKFY9uho34gNtPRbPp67HPtgNVT4WHU6pojDRDw+Eir7NLSVuejg/UXQ6opsSaH
	 6GEZrvBcN5iXdP7Tc5OSKQjzJie6N6eh/qkJQ9QZWmF3x8Na0xyYm9SN1dnPN6n7IfqlN
	 Xka0qquUeZKjR+X/fwyDcGQez7yFG6S19u7MQd5mJfgFkT+2eAQopq00fxYzGsMDmVPUP
	 15/+eh2PMBO8zwpN5AOTV8MO0xuFjgOzfM+W8r6j7x+VvDwEcnYwQCd0QL0lBAFwmNb2w
	 jKotHZexQLItKM69lkw+vGXuzuL6/9Yvma38JBlkXXCuUt3BQWylN4FdDjFWFqHtbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTOWToIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1B5606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTOWToIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CADB1F00936;
	Thu, 17 Dec 2026 06:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488015;
	bh=DmFLUlPeDPwGWHUUnrWBE44WbwckMkUqp9LtVjJ7Gc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTOWToIsr9eVrUJw6OLt6FTqpuP9bPT+Si9pCyXcAr5BaTkZhhjBUHjC3hWLdHAxZ
	 IMwwcFJ3kFqcq7fVIdDMA4c5OW2lDxAFioLf0CSemSwW7VWEA+gqHzSzMl0w+Akmjm
	 ZHD59AOOQDen2NC0qLhFxNqNEbx9UjG2d+tIFAipw63phGDQW8gzMOWrOvV/WLboNr
	 eJvVY68YxlywX1OgyBIE5hwVE5+eGpZXGRPSTgkweBdq1ToTbzofIMhVL7jyo8RDVW
	 MCf6s6Db0X5ivJq2Ugp+JfE8U3kcq95lZsVL5tBPGPlGSc8ehfFX3GOV0GTl3Z4Fa4
	 MYWntv4NjNJog==
Message-ID: <sashiko-outbox-274601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Handle composite error masks and
 retry -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217055646.2906771-1-madhavadas@google.com>
References: <20261217055646.2906771-1-madhavadas@google.com>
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
Date: Thu, 17 Dec 2026 06:13:34 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: ucsi: Retry partner tasks on -ECOMM"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217055646.2906=
771-1-madhavadas@google.com
