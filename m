Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221727;
	b=c9wxCCk5TrqowXeNr9NJN3F3/J0D6TtS6I1I9FbwbkLyn9+Tn8NM+Zg4XJv1EbhwStlT
	 2P/a90R3Hd2IT8cCJwGosRcwpw1MdzoQ4c7e75ABR88nf7duu3oD3LRE++kf1+mHI5wck
	 MFrIGdF/SiOOZEZFZ8En0vb2r3ud7lEXRvLGRu8IFBhkheOvJBaRL3GxRHpEtjj2EtbTY
	 YKJFv4siUcGOJTu8r+R0tCnzK4eFTg2Jrr8xW5KrmskBLfvDlrLpDzgwMudTUkzYRBQmK
	 xZsF8+1zaiMXlzc5KP1hNoeuUSe0K6USrE1iRf/U6VWM8wXXIF/Ri2oZJgFdxtqoOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221727;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AtOsPbw2t/I6KNVb+3P6Ix5GqqfylKqBz5jvRNMTYik=;
	b=QiPpbSppIerMZINt2Gt1ZAU7rTlczmUjPPli5pl5WdEVx1RUzirDQTyWcx0Hx2TKIq6s
	 EMzTjKbpPMsg3cyT2LUb5e+ZQOIOiMRw8jR/gncBpRvkp0+bT9PObjp4GvvNJ2K8Dt+nd
	 XiXgYi+XVtnmSCcj720K9Qlu44TFuzvC92IYVhgpYHOE5TipvIkEdmayiLLiuQq+kBtIa
	 64g16y6E60TmYkp3gZQcgZuFXCrvXS4Cg1PZA1fj2KyEOOzwEFOB0hlAaaxH3Or3uLi03
	 TUXdQjCZoRZ3rTqRj/mFs5jpECkFr+bOvW6302PEp5aVadBofCTMazd8/HsohhNKR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhyxyp4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A9F606A31A;
	Fri, 25 Dec 2026 18:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jhyxyp4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D3E1F000DA;
	Fri, 25 Dec 2026 18:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221727;
	bh=AtOsPbw2t/I6KNVb+3P6Ix5GqqfylKqBz5jvRNMTYik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jhyxyp4C0t10+jkCKXslPKU1tYkO9tXV5hHB3GTMCgt+R1kfqwXrNmfXOBh/Lh/H8
	 J/UFu9rS7dSFbpDPhlL1fsHLCMr5WQfAC7ggGbAcDEOIymog2sSl1bI2ROAK9B4FTt
	 4qq0/31PgsGMHedQ44NaNN0gqFZM6rfLnoobvAffGzP1Po4Wp94Zw+ZPKWpEyzDmgA
	 66MW8EhOELiYhGIQindoor3zR7LxqUkrtKX0odSB+NwafLXzjFAhtBcO/xW/XhRs7H
	 rZorwA0xvWmN1iv423S3qm0rDuwt3OHFj4P6Z5Lvx3VF75Gdb6+2WfnGTrofBmLsQo
	 sCItSv7nZo1Fw==
Date: Fri, 25 Dec 2026 19:02:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Michal Simek <michal.simek@amd.com>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Shyam Pandey <radhey.shyam.pandey@amd.com>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, "open list:USB SUBSYSTEM" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: Allow
 post-init-providers
Message-ID: <20261225-humorous-stingray-of-chemistry-ac7eb6@quoll>
References: <cover.1796913299.git.michal.simek@amd.com>
 <b109ae63f0213842b299cf29bbbb56757c6a5aa4.1796913299.git.michal.simek@amd.com>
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
In-Reply-To: <b109ae63f0213842b299cf29bbbb56757c6a5aa4.1796913299.git.michal.simek@amd.com>

On Thu, Dec 10, 2026 at 03:35:03PM +0100, Michal Simek wrote:
> The two peer hub nodes share one reset provider. Either peer can
> mark that provider as not required for its own initialization.

But both need it, honestly. If device with post-init property probes
first, then its probe or early calls will fail.

Best regards,
Krzysztof

