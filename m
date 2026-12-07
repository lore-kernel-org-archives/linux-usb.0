Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675288;
	b=IVMiz7RIlNW1NEW7NpFFXm9rYTbQ7zal4TSRPPLvqkJ2FEk9est+9BJZT8Wfc/n7iZbZ
	 rieodhfMdc7Ls4ZjeJBj8vWTSfti70Qno3bP+/U+vQPEOIZ1gHNcf1eOlH/R13b1YO6D3
	 mum4nzTGss6tVgfQjAHoec7HVOKGnvMSa/ZDLB1clYW/y/kvjBkZKJib7HtXy5ON3g29F
	 xt4qvRlbIR3GCHRsdm4H1EborrE1OHP/h/0YWKGaiNNBjmG7dixUEderzKtRdR6UohWRe
	 AwHgS+BN3UR2eyTN4WpuzLM71c5dVxlzMGDFIPcHjTnPc8oVY8hKoMcrcoogVAPZeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675288;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G2U3awxvybKKBUgqQnG6h44QKZZVJmCK2tYIhpvWaA8=;
	b=zA4F17w2jfNs8b3Yu1eWh+fKFafmCl+f6sixS93jIEa+duQiL4mbGAVQzFR+o9km6Ear
	 mXT4Kc7Tu8Yuyar2s76lEdIUyg/8NgDm+hmPAlzV3I1sr/QLdUTc60xmo0BDlQGhreQW+
	 72Mg2rYQFoKtA2QrAev0fTbOj2F6OcfO35TS2eDhWWjvoDyLAHTY0CMYYUz7ByrPhDHka
	 Ghd6DlOmoNccfQdzH5QarGW2BzhCTp/PMwSXMKtTw/uK008MZ8/rL+KJOyUf6ALNHD74g
	 ZEJHixGUVTzNRW48GqwEwYLhrWVF9JZkPYvf6t/ztGUGduOoGJBCcrpfZdBs9UayaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKOiZije;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED511606A330;
	Mon,  7 Dec 2026 20:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKOiZije
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DAE1F00A04;
	Mon,  7 Dec 2026 20:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675287;
	bh=G2U3awxvybKKBUgqQnG6h44QKZZVJmCK2tYIhpvWaA8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gKOiZijeD/pWFHOxGYNYiGUvgxlfBOlez1PsIoQcDdFdLU62/1e/SWn0lwQyZApZO
	 8gc3eOUs8ArT/is3FXi49jPkv0FglMZD9lSkkWFK+5y4pM5BhZUJv0/U97/N9L0uJR
	 UQd12Xr30W8HGRi48xBkHC3ePPGRHVQYjHABRejaMdBRCAQst0fNTGB2ylgE1XPaIV
	 nP+SDT1ZX5teTL4s/eBLlnQHRfz/xFo2GcaJT7Y0W8K7nAlyPT4RWcwxWKYscuisK/
	 MJ8yhuhw1mFPMhz+aPC2cRGFMDz0aejzA+N/od89mF+e+O2+4DIdIpA1gYT7QBBoAc
	 uHcMbMkDQMQcw==
Date: Mon, 7 Dec 2026 14:28:05 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Chanwoo Choi <cw00.choi@samsung.com>,
	MyungJoo Ham <myungjoo.ham@samsung.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: extcon: ptn5150: Document CON_DET
 enable
Message-ID: <179667528497.3277099.7381613621611338061.robh@kernel.org>
References: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>


On Sun, 29 Nov 2026 18:41:59 +0100, Marek Vasut wrote:
> Document boolean property "nxp,con-det-enable", which selects whether the
> CON_DET signal is output on Pin 5 of the chip. Chip default is disabled,
> which is also the behavior when the property is not present.
> 
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: Chanwoo Choi <cw00.choi@samsung.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Krzysztof Kozlowski <krzk@kernel.org>
> Cc: MyungJoo Ham <myungjoo.ham@samsung.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> ---
> V2: No change
> ---
>  Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

