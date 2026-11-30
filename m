Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002134;
	b=EWqzLIYLpzZvyLgDUaNikG/yLmkPIPX3HsaVjFDiWTytMxMCK392uQrpc5b+sZVoridV
	 +V0ceTj/diL6oguAgZMUpz6HhBYINfW2IbSdM3VeLVANtDe+7nnvxQDr7BpJZrNOyNM94
	 u3clZdAv9QZz1eCn/qff2Z0CPiVf+WxDnPFlvdk+D4Xj5PS5DiGpUCgCivWq2iHfOOKYt
	 HvFAnB8nj94d72X2B1RVAjU8Lk8msxXbLpGy/wI+kma8tOGcOSh+14+eRPemGszBmP2cM
	 PJT+56Bkb3mLZsrS52HD7Zc9OJMyMvJzQGsdMO1VWLOYePtrpuRmuyrPEMQUX4XaeLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZDnkevrtabh6FEtZ3I8l7K3eDzIA+pLQUHBqgWUsbas=;
	b=oryN/LTNfeemJ9MeXU9KWMcuu783KFfOYFPx3kHplHdoDwRCJu24eBe/HVDrZvZM37X9
	 2o/x7i741YfYzRUtrWUFQPrrWFyc5ZhwfjsZdUr7cr3I4ukXz4EYbm8mQTx/Df6FH0XTA
	 fWQ9tMzlaaV1uqQOvxAQo9t4kJfEIBUQeNvVrhYGn1Tun2A1hNrICdKJ0fmxr66rxgWif
	 gWR0WYu9eRldlz8Pxfoc/frO0bDvEJ1seWwXXwDydboz2a7UpkZPyDBunvmgWS2eUMxCE
	 ZgX/MSZK6FQNn2ZJ+As5AZT6BJo8NSC3rVHk243Y+EML5kYgBcwmK5yvqrtPuoyguNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwnPiS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9094606A33C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 01:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwnPiS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C28C1F00897;
	Mon, 30 Nov 2026 01:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796002134;
	bh=ZDnkevrtabh6FEtZ3I8l7K3eDzIA+pLQUHBqgWUsbas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fKwnPiS4jq93ZSUCp/tVT6IB7l4zrF6kcV6lPOYzBvZDdUeUhAlB/+CHvOlHoaurJ
	 RgRIjVJ5CK5eZ3sgLy5oGaP5MTn/8wQ1GKI6LQD1vBFmfGDMOwq2gOwpjEFWVntN9I
	 AJWn97a+MDGeJEjHZ7ZHF92cw9ySdOzGjoQvoyX9eHwToUoTWVxTcIi7ya2PkzJJUV
	 /nB+Y3aWZSgxqd4YGutsL9N0+YCKtzPLc8n2iQaBCLglfBD+yJWRJfleRiyQmi8xaS
	 ttqopSYBC1VcK6yPlaoE+s7StjRI+E7AwEemilbeZnWfxh0fevmj1M3t7ciItNm50G
	 X+H/qxXIQpBvw==
Message-ID: <sashiko-outbox-240196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] Add Allwinner A733 USB 2.0 host support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:28:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130011623.3475=
209-1-alastair@d-silva.org
