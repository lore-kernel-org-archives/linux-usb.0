Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274624;
	b=bGgqo/4o64mj1SKANUgVHUN83aZdus++cHv5fDZyN41liNGImQyQdv+u5aXmewmoZ2TU
	 HKXr7nYbCrNorEjy7u8y7UrvONrhu7fF4bZ4qZgZx4RomTVxIi4GkM4MefBHvY2ziqsrd
	 Rh7gy2br+wV7dUh6LPiy7A+wTnYBimrANi8Zlgu8Fx3VUpj2BHj/v2so1EJ6MxmmXxTMF
	 vL61RX53L5YqxARgJYwlVq8dsRnZyTTybioeuapVbavfbA8+30OmFkUP7fqlKGB7RZ2/4
	 y0gp3vPjA/h6W0oqL5lSwpTUT2L9GL3AYElJk8f85VcH5DTKMj0fQbmwrQHtgWttZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SOVU6PjBpOB8Mfwt5IV49INf39jfhgKt3CWv/oFAPJ8=;
	b=I/sVyu2HyolBPut9Z7bawgD9jR4NYnz4a4L3RFWLW79F670m6A6oyB81vGGbLJTtcqc7
	 gw2ZjIyMigycjR6nOQwNAX9gHHRUEq7JgofE/7UuGaxmPMJe2zDscmzQhDJTGoTmK+7E2
	 H5nbMbgAJXZf4OffK2BSuSmve0tUxW/Oc+F/6XZfrJ8YYZFjdkzrP0x6xj1kP4wBCqxJg
	 pQ/GL16zqEwrEhHH9tbY9VGzV2yJsXFJ6z2E4rx2LrD8LMfiifzlegQXasHL2BdkWSuEp
	 S0GHyH8ctvoQ2gRTdiqvCAQCcY8FuFTK6OMeq3HW39Bt4JwPX6q21EfJZN25oQmPnbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV70GrGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE200606A321;
	Mon, 14 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV70GrGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36F31F00936;
	Mon, 14 Dec 2026 18:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274624;
	bh=SOVU6PjBpOB8Mfwt5IV49INf39jfhgKt3CWv/oFAPJ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LV70GrGcO+UhYk5Wf1jmgLdasga2PF3SyxvrAOdAD9qQiLBTE32xb9CbhVuho2xdF
	 odBDa9sUMGKdlX+RUa5kPnaQYnv96TnxLGN1RNF+YL0YkHUaKEwmiTqRxot1ArvOF2
	 qTZOKwC8O16TrZnQO4EALPY+eJhrsTF+G7BQKfPxIcR6QOoYaMqC+8mblYcejrMHi1
	 LeM7IqBQbxrFWMxyRsZeP2NhfyI6EVQh68kX2xhhMDUEinBnFVn/78dic2UtHlQgFm
	 rZhHfHAKeNi+JXubP8NArIYw7skdxcToxhrKCc5MM5YC9nPlIW/mDm1ckNLTORKm/s
	 msueDoAJ9fQsw==
Date: Mon, 14 Dec 2026 12:57:01 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: devicetree@vger.kernel.org, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-usb@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: generic-ohci: Restrict
 access-controllers to ST STM32MP2 SoC
Message-ID: <179727462141.1480785.13940464962214081007.robh@kernel.org>
References: <20261212180757.160633-1-marex@nabladev.com>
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
In-Reply-To: <20261212180757.160633-1-marex@nabladev.com>


On Sat, 12 Dec 2026 19:07:39 +0100, Marek Vasut wrote:
> Tighten the access-controllers DT property availability, restrict it
> only to ST STM32MP2 SoC, which is currently the only known user of it.
> Once more users start using access-controllers, the restriction can be
> losened here.
> 
> Signed-off-by: Marek Vasut <marex@nabladev.com>
> ---
> Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: linux-usb@vger.kernel.org
> ---
> V2: Rebase on next-20261211
> ---
>  Documentation/devicetree/bindings/usb/generic-ohci.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

