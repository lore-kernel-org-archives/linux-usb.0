Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598076;
	b=I+RDCFciVrcQ8+7+seNOCsTuD3a8xiDa5sbYRTkMkVKuTr2UtyfZDTWtvwc2ZvYVdX6u
	 /jTQkz1inJG+47QvUKQAd081mnGmRhUhQVchBbsQunbCZCWulKrHu1QSKnZfvwDt/NG5/
	 w+OMPpYwOnGQp5BJoHbeAOUXUFHlZ5xfihQ91k5c83I0cGm8taFP19mnGfj5C65O7rMWQ
	 BFjC5ZxdbNavpjM4w+9yXi5ms4GN93nILEVWa4bCJEYDKR/G0y5RqG4KL6ZPyK+7z0fwL
	 P1QyWMtKpEEF3SDplUM9m/Mi8dyuUZOQnp2oSLReuldNsfSLiBvqcrFnszE7E6AwFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xFyk+2lzZN+D+/+76mn2wBqJlEFrAgqpQHlyttyd9pU=;
	b=EB2CHo4NiMrXHSzs+KvXs+LUwp0ebPDkS029behjH1hYyqVpIPkwL9RQTMMXjOLgfH/a
	 FV/4rMKZGmVZJa+AUR1Ht8w9f8qAEQiC5YyQB4ShoU/zJYjt3N0UFKyj1UVSpqj9bNKyX
	 hHWTILZcExHzR5yt9HqNC7CZjn9yUN9sjg2FdZkdbV+fgQlj7cTDg/+8xSlbVQc84tTp9
	 FOgKYEGWQz/M87KOhvstPRXXjbzf58NP3FARMODhO80+Kc2gE57rkEBM6d69GhKz8k7GN
	 RzY+kksLLC3IvapsNRywcyDXSyj0OoUH1tfBbCam1oWFyv27S+Yw4XpnZfnWayYmNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4EZv+1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FF7606A68A
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4EZv+1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149041F000DA;
	Fri, 18 Dec 2026 12:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598076;
	bh=xFyk+2lzZN+D+/+76mn2wBqJlEFrAgqpQHlyttyd9pU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X4EZv+1FfgCBkaGo6pzsrD/8F4iVihHOkCCxJtfuXcPG5UxliZwV+eMnOYd3c9LAL
	 FUqjcfuhhwb3mPoP0ZvRSouy2E3igBgVcWst3qyGLLngRrZJNylDg8Q/Ee8O1AsFsq
	 feZdjU1SbdQBIHdKszCI2Z1q/B6IWon97FE5g4XBDa9IrmGhPiKQK/IfFLFTTaypAL
	 jlpnnxUT+F1ZbEB29OMLuHakC/O9SmClcsnwY7JZzNI5s2r077pc0iBX+N/pw+LojQ
	 IoX4lTiPd8Mr6x9p9ZXyccR684KQ80uWvHW+X4yneRspJU5Fkko/4H96ffV7Ni9ucN
	 s7WUc2o52lprw==
Message-ID: <sashiko-outbox-277666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for
 Camano and the OnePlus Nord CE 4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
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
Date: Fri, 18 Dec 2026 12:47:55 +0000

Sashiko has finished reviewing this 23-patch series:

- Patches 1-14 and 16-21: no issues found.
- Patch 15 ("dt-bindings: usb: qcom,snps-dwc3: Add Camano compatible"):
  1 potential issue (1 Low)
- Patch 22 ("arm64: dts: qcom: Add initial Camano dtsi"): 6 potential
  issues (3 High, 2 Medium, 1 Low)
- Patch 23 ("arm64: dts: qcom: Add OnePlus Nord CE 4"): 3 potential
  issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 15, 22,
and 23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sm7550-soc=
-id-v1-v3-0-33971f121835@inferno0230.in
