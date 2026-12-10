Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891593;
	b=ZPn4TzbkVPxAWnmcQsWAp6VlqfBGF+tnkr7dxk/P+E7f6kFxr6sZpZ+mAOuvSUAjJ4XI
	 /DlOsnIiPDnFpAzzyQ1zcq+zQDyyS4djtTjZLLw7meoak5hGp0pBp5k0VtveXysPy+c6n
	 TscjbCopHOZG/iRNiy7rg/qcYjny0egX3yxvkBX3QiPnmgnXnTNWMxp0M5UdkmYjIqMDH
	 fkKpwVA7U7G2SYl8eNfu70YrX7VQgLyMtE9SuXKU3Y9zvsrkHwPtRvC0KsyYoNT2zLCvb
	 tO+ybKXYERh/8ssKDrQ0wponGjRdPhz6kxz1BBmxBZ6bltQARcOa/P3aaiFCuJ8/KCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891593;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Yf5IAGpwDY6WoWRNXbzOF9fBjwVkoKTRCiGbSW5W7I=;
	b=Jjmrmir6bQR4fVDS2fV6/HBMVjp7683FLG37aCZg61ULl7u9AWApMRTyEPxGJlfITQbM
	 Lqxuq31fREDmzTC4QQgElr9GbFjRsZ0MarMh+cdldtl7jlDJe8/S2f/joLp+z7JjV7eaW
	 KtABzGkAEDs+Ay71fa64w2qzPAzSaTdEBU2FvaEYHGbusLI2T5dg1C2M8BDdkxJbWheQ+
	 rbJplPONCXV5AABXWNQ5U6tOeawRMNUSmMhjEwbHT+9fZxocV1f9cz0oIIF3ZcFfcPf7R
	 9fbzRcpWfuwPGzd+X0LT+F94BYpkxVS6bt9PXPL5vR33cjNP58HmRraUFP1Pl/4dFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ID+owkLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E0A606A327;
	Thu, 10 Dec 2026 08:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ID+owkLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607E71F0092B;
	Thu, 10 Dec 2026 08:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891593;
	bh=4Yf5IAGpwDY6WoWRNXbzOF9fBjwVkoKTRCiGbSW5W7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ID+owkLzJoHqkJ74bjXe0sXUDnquWSdiZLfDNVz0zzxK4v8/086NSHPSiXguajP/J
	 f7G9f04cmK7KzK8vKStPObYgPxqg5m6Un+LqNcxvtJQQwzK5ffCZeGkNdCkC+2sth0
	 FxhQ5CYWQkk7sDVf84JEDbO0P1sv36iCRQyUn4ra4f+jbIKab8hSJRc2IppiDjKgOw
	 cu5PyyTzy3gvO1ghlutJ7q5B1Iae/o5UtKHDLtbByhG5LSDGijQ+cycG6tNgy7tWq+
	 oJkluUew9txkXo+KWOxAUkNcwv/wo/i0oZj3yRbzAE0e2ppWU/IHBQfz/UVS5Pnycj
	 6+1Y2Tju5ChrQ==
Date: Thu, 10 Dec 2026 09:33:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Mathias Nyman <mathias.nyman@intel.com>, kernel@collabora.com, 
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
Message-ID: <20261210-fine-mutant-stoat-7e0cfe@quoll>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
 <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>

On Thu, Dec 03, 2026 at 02:37:24PM +0100, Louis-Alexis Eyraud wrote:
> Of the five USB controllers present on the MediaTek MT8189 SoC, only
> one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Mention the fix for enum, please.

Best regards,
Krzysztof

