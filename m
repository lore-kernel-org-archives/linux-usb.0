Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481399;
	b=pyxZ/uekuALUZ+iBnI7AcsOpBtD3NGoXPZIDZAKlYIkWriLcnowWUvhjytUfJnSuO35d
	 gPnqjq2ppbrXast7/slmmvms5rmvc4JGpxPqpv9yrAoOZN8MkX1JXsnNNcqfc4K+bZe//
	 h7ETfaa1lW7JhxbzldnP+e+pTakOBHBSUurwfOs8FFlIVQsBEJdqFA/4zbhK6nfS9BakJ
	 8ik09QhSysO5QWpS59MaWntszj99TQnNc1OL6jWG5dSRUxj491G8jDyJMfBsNzz0ACNYD
	 3JWP1r+005HVCwppTAMjRrYVu+RYhzSYB2KwwC9uHhyFpzxJem/3XvQgofOi+LQrPHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ptkbGnctq2+WFRjFQkBHpRJrcYZ+KHBQqO7tclmaILY=;
	b=lANG6EWF+fA7kkG/2PbKHKytg9oEny1HYLZFU4aMC+hkZ2fyopHxsJMoXkUw/jjDPYpt
	 JfxPPJ3jGN6bNlLrOgMXDR+q7+degWWbE+o0icy/4+TGBwmIfo7U7kRzozChycjEY7ICv
	 RN55kej0/08T3WnqB0c2rZy+qEXlZpeh5ifBnxweIaYwK7HEFPksj4znMHASjdggk6SV6
	 2vsK+M41Y1q+14C029AObuCCnX1zuBDarf/xZ+MYk5SbF7VgT9PGD9YKZnVMr+e1Ep/0g
	 xBbNo6MR/2TLzHWSDMbk/ojk7jiFIXTpFJYNehV6vueySJNS+U97TtprPgtCT7CHUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkxQQ1gl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C2606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkxQQ1gl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D0E1F000DA;
	Mon, 28 Dec 2026 18:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481398;
	bh=ptkbGnctq2+WFRjFQkBHpRJrcYZ+KHBQqO7tclmaILY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lkxQQ1glGuIeyCWIZ8Q/57R0KuMKrxrXIOpIClh4yGa6qdweIw8Ne50ARTOh/KCpZ
	 /t95tEuq53LbrVwGRbWynHR56tbHWV+eUCbrTCCFoXwfBrSLs9itCQBHjGX/Qa88mi
	 ZTSYd15rSXmT5cH49GfSA5jFMILW/qsdD6TjZY9gMYWCadROMKdUCiQuHLHFovqzKC
	 42+GSBFilQwaQaQ8ete4zadL5IepE6z66Uddep3WA3bl3nN5yUupZWROlMf7pb4Flc
	 eKopDnKzYxHdcPoK64jyKSMn+hCJ/dQ5yExApWLhUJrrFAbpw5FLmY5R5FT6NfPNSW
	 I1K5ygRbGPySg==
Message-ID: <sashiko-outbox-290703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: usb: qcom,dwc3: Document legacy extcon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bjorn Andersson" <bjorn.andersson@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
References: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 18:09:57 +0000

> dt-validate rejects `extcon` in the Qualcomm DWC3 wrapper nodes on a
> variety of Qualcomm MSM8996-based boards, including the DragonBoard
> 820c. The legacy glue driver uses the glue's connector's USB and
> USB-HOST cable states to update the QSCRATCH VBUS override, so removing
> the phandles or relying on the child's extcon would alter runtime
> behavior.
>=20
> Longer term these nodes should be migrated to "qcom,snps-dwc3", but
> backwards compatibility would need to be maintained (at least for some
> time). Describe the existing one- or two-phandle property in the legacy
> wrapper binding and mark it deprecated.
>=20
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-db820c-ext=
con-v1-1-6eefed91c2d3@oss.qualcomm.com?part=3D1
