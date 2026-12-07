Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675144;
	b=zfgr9PtAPQTaazU8ZJoSwCVNH1mqj8z1J3r/D5YYfJwcYkwy69WW+TQEOTO4oQl6iLXA
	 xFvFPH4cPelNIVqUUxxJyq8m+bma7bWtWhAQCTbEH6UcydrLv15jRzHBFk2XWoUU6cmDm
	 o+nDBJwhTaWQyeMGRIAlTISoXQtG1N7W6J7xiFrl6GKxCZb6gqE0c51u5A19lLhOXb2i9
	 INSZKKGxZ/6XQihLTsiExrcCV19K7hkhfasPdrvbKFbQ3e5xIckNds8+3Z0pUcfAJijcF
	 fDMpN11ilfb6H2sD4A+UGyFH8lig2CcJHHkYMObXhnXjk2O3c08hNosbK3yFggPhA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675144;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1x0RgS6h+sLUh30oMO4fm4hv9jaUGGonHtE5bA8TGFc=;
	b=jZkimq6543nhNv7i6oq0HqQT06a1UI3F/+/PRbtW7Naaf0UK08Hjrbj2lNsjiz1MGXi4
	 IwJE5IEBPcEqeIyT7CyQaUp35zYg3EclsWUoMGcAQryirymOH3oUv2P8LSlJ5QL2LPxLP
	 iWAii9pvvaAv4DLsJxtSUgWym9rDxiWibCwrnJdJ0pyx7EcfUVl99WvshtfpDunXulJnF
	 ZmKiRiqfQHAY4kPwb3ytpBUMCwg4VdZw4k4n3g3FkyvvwDYXkTWZJy1yWT7uXshyeswwk
	 Uwy5t/gEaZLBi8VzLzRcjOPAf9eLhIfwitUXdF/atJSckLuO8QDUC5NweSRhXW5CDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmsbDv8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8AB606A31C;
	Mon,  7 Dec 2026 20:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmsbDv8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B742B1F0093B;
	Mon,  7 Dec 2026 20:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675144;
	bh=1x0RgS6h+sLUh30oMO4fm4hv9jaUGGonHtE5bA8TGFc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PmsbDv8RuhsDaLDRFfBiEtVmeEJ4AWeJlDNp0X51yCJYWI918BSy6MiQUmyIr1HzF
	 vg7O+EDlSpbsM3tL0cjiQXPCwDRw4PD0jXb8Ct1SP8FRQG0WT03/rY/jBU1426wQa9
	 FyMg3ouyfTxcknMhZIwgQBlisZTm+UWn6qpXV0ilxZkJvYkevrlpb5vOqlCvPa0A3X
	 hRAWC25QcTzAmb1Bv1JBr/DgAA7Z9b4OZ8bWAQ8o1F4BXrXVxdoimGyyHKsXoFobwq
	 mtXZUhQ5BL3kOmqgkWnH4lZjfbYE+rl9DJcxF7m2j1MoTSK8+YV9w6nkbZgOPkBpDy
	 rUXh8ZndNnuGA==
Date: Mon, 7 Dec 2026 14:25:41 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>, linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add
 the T7 compatible
Message-ID: <179667514139.3268250.5413900284116362615.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-8-tanure@linux.com>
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
In-Reply-To: <20261129092810.146043-8-tanure@linux.com>


On Sun, 29 Nov 2026 09:28:08 +0000, Lucas Tanure wrote:
> The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
> described, so its USB ports cannot run at SuperSpeed.
> 
> The T7 PHY needs different settings, so it needs its own compatible. It
> also has a second reset, for its register interface. Its USB 3 lane is
> tuned through USB control registers outside the PHY range, so it takes
> them as a second register range.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
>  1 file changed, 44 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

