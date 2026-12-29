Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552169;
	b=w8CspIIPhj4RI6gc1DOx5hxOOzj59RdGB6bCGq7T3O+ojpLNcKwN1Vu/Om98uBKvsi8y
	 VJ/FK0U/ONxVmXsyqQQHRUkDksqAsk3bQ9taRZ/WfIcq8MceydDsEHOefDcZtxCUkKFQJ
	 02eZJBlHJD1R77l4+mBT/+DFum/RSiDdFdYpl5epabwKjKAoxEPZpLf3F4ZzNFyl+KfDS
	 cmg5bRs+TK8WGDknTKcPcrjp3OViEi9Y+yLMDE1ybq+x9JQsBJPa1Fo06VeTExAEW0W4P
	 LRfXY6Bv2af5HcLeAuRxkF6vBqmh0IG/qZuR811lZV46Pw93xHJxmwZdY103SEZKI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3N8HcqnaEqHY0lGszJRUvgPfLEjqM7mjjQqPmtvBf6I=;
	b=y6IrT64Zk5WzyQwEiP7/U9Mvi8KRnmWTmCCVNJYwphiv3WDfBjmIAXSRaKdwrl/Xq4Y3
	 F5ZLx4E4f26QmUBl/6Ar5FzzyrIMtcGG/gBUXJXDDXZuiH2rAeOLQF3zS51uZXJi0flvT
	 M8STk9tQ11moPAU8RMxicjT30QbYMQ5uc7AO205g+/1NDPd7CmB/VO2D0SrSM4lcDBfwu
	 cExpuaYY34bdJF0A4QjIA2NSjW5SsAsun/FFubwDzm8AKhM9EP3umpPKZ/700PV1WtDZQ
	 vtgaIv0cvrMJ9p0GGPUGZzjNrpI64vkDUEIJw7bOloPol+LZp8liQ/osxS2KREntYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iht7K/T+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEC0606A31F;
	Tue, 29 Dec 2026 13:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iht7K/T+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126F31F000D9;
	Tue, 29 Dec 2026 13:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798552169;
	bh=3N8HcqnaEqHY0lGszJRUvgPfLEjqM7mjjQqPmtvBf6I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Iht7K/T+i3OaMi3Ytq5dR0u8aMZA+eKE9u4vTslLISD0qIeYfjIN70gPL9+5Oe1lv
	 OFQI0QLgnI1d5HZxk3i/i6YjiXXkuGX7ouvZHE8BWCA4Wg9/Hjvq9DmvEtO3FHah5K
	 dNhNZyLh8BDG3j/yZjaklBsSZMAb0S3BMKO1bYLqoau4jOUKZn9hK0fK0c3+Xlt0qr
	 JXK1b+a1ogC+zCizQRKbpkOWc7tLK+KjM2l1a+o/e4b/L+swTuJ1g9b1vVncsSuvfZ
	 kftGXpmWhmQBlhgOuZ4L1QV7uv6qEz97hu3mA3XxxkOmnKAJJG7T9Jzy3qeMgfSef5
	 rjZ2CP4GyaaPg==
Date: Tue, 29 Dec 2026 07:49:27 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-usb@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-msm@vger.kernel.org,
	Wesley Cheng <quic_wcheng@quicinc.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: usb: qcom,dwc3: Document legacy extcon
Message-ID: <179855216731.1849034.8829050572837386537.robh@kernel.org>
References: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>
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
In-Reply-To: <20261228-db820c-extcon-v1-1-6eefed91c2d3@oss.qualcomm.com>


On Mon, 28 Dec 2026 12:03:52 -0600, Bjorn Andersson wrote:
> dt-validate rejects `extcon` in the Qualcomm DWC3 wrapper nodes on a
> variety of Qualcomm MSM8996-based boards, including the DragonBoard
> 820c. The legacy glue driver uses the glue's connector's USB and
> USB-HOST cable states to update the QSCRATCH VBUS override, so removing
> the phandles or relying on the child's extcon would alter runtime
> behavior.
> 
> Longer term these nodes should be migrated to "qcom,snps-dwc3", but
> backwards compatibility would need to be maintained (at least for some
> time). Describe the existing one- or two-phandle property in the legacy
> wrapper binding and mark it deprecated.
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/qcom,dwc3.yaml | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

