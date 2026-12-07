Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674797;
	b=Yz982Cv1JYZmO7TLHV0pGdCgg+poqbgV6nWRwr1eRiCm3kKv/Nos/NfEj2/Yv4NLs7zh
	 LlZtB+M9Hyad/CIpdwE6NOg7j3uIDuVpL+rjxzfib7tTdEWsmulIj2JBpG4kAr5rp34yF
	 9mkRTcpiqblSmhyBaLSZSp9pVjJHRb1WJLz8bY/Mv2+7mbrw9XAovRXTbKUCs1HFUD5iU
	 Yq1aF4Hrb6Rt6fayIdoi1cnVISHxEm0T526OURxxM2m3/1J1KGgCwiThCT/aLwKvHUhhu
	 P59L2ArxWj45kEb+50O2S0AN4BWSS0QPlJzqPgawy//cUJhYlHDDVNNlirwKbQkkPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SHsa9zkYOzUzgEd2tM1KksE/+V8Vmp2UyPxTd5Gc8jE=;
	b=MoiKElc8LbV6/3C3mqYLuI2xp4XbR1qLBd0FLK5z7CRs3gNpzSWESS3nXLeOir3+SjZq
	 RKkDCEDVaX43AslO8KQZCTN4ZQ/hDvKPbm4qMUTgYbodX5iS6oN2NXqJu8d06oDwCwnbY
	 Xj+qob2J+f34dBcTrRYlFHfM/qYae/cruC9MnmxSO5N9urnOdGKxzwN82mJ51B0uaYhtF
	 Yn37hUuHN5SwWyV1IPvx1GQueC22DiTn3d5NufGHMaR0Dyikfn32h3BThUBhnR4OlhK6A
	 K8gBYff+3rYYxJa5oReo4n3OUyC932L5pEXTtdps2GVU8Hs6XNSWYk5mrBN7CsRVKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQw5D5Sp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1AC606A31C;
	Mon,  7 Dec 2026 20:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQw5D5Sp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9851F00936;
	Mon,  7 Dec 2026 20:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674796;
	bh=SHsa9zkYOzUzgEd2tM1KksE/+V8Vmp2UyPxTd5Gc8jE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQw5D5SpSK7mi+lfGvwCPUT5xyV45cgMkDbXShGfDlIrG44c9nHXvZqqM4CQW/zRP
	 64guL+6RQn4TDG8KmBKmRZ7ip00HI5jGy0xaRtNjDX2F3jgONmneHwSrXQujUhlDDF
	 eZToO00JSN7UulnyPX6PCp/rTXynbeUpy4TvrbckyLayILvUvH9BbVehCmZAWyQaTd
	 oJTBEFPRsTdXsElbmxpCQGTb7kBJMBo1XLsXDNRd7InwbOmIqsjAh23dL8oY2DJm5Y
	 eaPOH1rqing+Fj3mMZ6wDgUS0TmdK3dhFdNIAx2WVgKO5laJb+zawUvra60uOp8reT
	 XzJiYkYhCYyDg==
Date: Mon, 7 Dec 2026 14:19:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org, linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7
 compatible
Message-ID: <179667479414.3130977.14918247818638496914.robh@kernel.org>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-2-tanure@linux.com>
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
In-Reply-To: <20261129092810.146043-2-tanure@linux.com>


On Sun, 29 Nov 2026 09:28:02 +0000, Lucas Tanure wrote:
> The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
> so it needs its own compatible.
> 
> On the T7 each port also has a small block of control registers that
> take the port out of reset and select host mode. They are per port and
> sit outside the PHY register range, so the T7 PHY takes them as a second
> register range.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
>  1 file changed, 40 insertions(+), 13 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

