Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357750;
	b=V26WwK2rnNE6ooQcl+9Gk1L750W/Bu3m/Uri273Kjavs7nySMk8f+4q5sC9qjIx12dPX
	 qOj/lKSZomLOqSldHPbk6YuqzT8pd2N9d8/cWvrsYWwODqDu+t3aB0aguXmpu565DhJFd
	 Yu3Bbb8fUYivYJ4xlmMPj7cWK5mdN1g+dkAfHUYRLF21si6aBe8ZOtwcjTVSa2w8hE5d/
	 51lOO9ou4p4R8Oh2topQtpxvgnyreOyeXHPVsb07/ny5z+477fac3bzMY7EegyDiDTVTG
	 St9KKThez1le5znttj2nUco8GZq2NAAujyBZ39SCrNreudFBNqZEEJYl0OhdvxlHVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357750;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qKKVVq1eEntvawW8tFOkb2HPTQAEO1VuHh14aJraDAw=;
	b=irU7ckOn0Q9S6iCE0pahfUsX0zQK0p666y4yJN5UPrVIXPPZmEZgbh0RC6B0IPD6zz+i
	 tDNxkIWXwFrMQUKe9oW1ejPSYinnqIrglj9J6sJb1s3Qu8+3Upt7hrqZS9gv+m/l24shv
	 mvbbdZuUaqpKBiiZEBG2tzW8hKoAjK1yDX3bzuMMzMhv2d/vv+t3XQ96yVPpQ2NkI4WS1
	 pnFtk9WLQwJ+9dmWSITJDI6mQNpka0wM5MObegBTnmUfCxg5BKJJHaSoXvXzdGRCwE6xH
	 HKDePV4d58atcGkV7AjoDIsxNvpjx0gzBWJqdXVnHhQj/DmhWbPDPpFVT/nGktrt0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFvHLsAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A14606A31D;
	Tue, 15 Dec 2026 18:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFvHLsAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477311F00936;
	Tue, 15 Dec 2026 18:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357750;
	bh=qKKVVq1eEntvawW8tFOkb2HPTQAEO1VuHh14aJraDAw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GFvHLsAopkHasA2pHmFj7/0gvdeuPy/DP+tbR6owyVaLMhnVG7VNz1mebpjvdH1rg
	 +hRQEErzaRReMEvXvP6cip7NkPqTktZOOo3CbNZeNxP4bx3Cvwb7sVSHoSdO+/CHJm
	 XfImYrkYE5gwUXkPxIQA2DtfJengAswyui5CDim8bjd9uHRgoTi6PTeZesDfVv2Vms
	 Uf4hag/eP7xTzgPIUVuo9YIAWd6GxSh2XK84dxl85E6YwMARoRr8Ka08ddJi0dCFjt
	 KJpKgI2GAQhW7J8RG0E9JkgW5pkv+vtJ2qH4y1vWY8NodbkZBqxh11hJ5mtemerTq1
	 J8scVEPSWXSsA==
Date: Tue, 15 Dec 2026 12:02:29 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: devicetree@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org, linux-usb@vger.kernel.org,
	Anand Moon <linux.amoon@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Dennis Gilmore <dgilmore@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: usb: vialab,vl817: Add VL815
Message-ID: <179735774846.10044.15930048850183103285.robh@kernel.org>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
 <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>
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
In-Reply-To: <20261203-h64-usb-fault-leds-v1-2-8d2ff6b6c742@iav.lv>


On Thu, 03 Dec 2026 20:51:00 +0000, Igor Velkov wrote:
> VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
> VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
> SuperSpeed hub with ID 2109:0815.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

