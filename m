Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392905;
	b=BRdEcDZsUHTBPVysq0s4SIJfEK7TQ1gQrmkmYoHFJLctDelwTqonKBATKrM1vC7WoEId
	 msWz8b3ZMXht6aRZto9M8aE7+UdrVWk0/5kuNeIrNJdL7xhmMzmGAz5+Xprk196oy5+SI
	 LZiYAI4i0E8VHkxM88NAooBegBIAxtlyUkFGsHMDxadY7mukg1jR5gPIgnqUNcVaR+UDb
	 guWZ1iR44/WMlBijH+7lSyWuCiaMdrguEEv3nkoo2DLSPdeC52ofEtUNoccIv189/nbEL
	 0MnfILACex8VIA6EuHv0iVSbx6DCr8NhzhtHx1rp/WXOood7sR45o5BUnxkPRsK0ykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=li9iQ7MOeKivvPDLhob27z7RvACIrxeCgmaInrilpcA=;
	b=05EfkF6v49CDrKLbUylqWqcdAJ7jUtcYPTK8CY1vtpn2KvPcmZQh2PYecif/rBNpIiUW
	 5DD76GWfJ0sl+wMUSCRZMhTxAPt5pzQ5RtLRe3jzhjZAE4ss0os59w5S+b2TJWuOPfVyw
	 vbdqjaHr5mVsCUYwgt16Pv+DjUwfMzDr9u4OVEXiEs8sF3RO9C1cRtWPuimEgbLfTLBkK
	 ykd5o9qGp0vP7fzaV+MhnhETVpmkwc1ksyOj72TkMbFJoUA/Coa2RNZuV2kfANf5W4nIh
	 icnCd4BUIg6McgFXF4GUX8GGDJ6TTxLv8On1W9Nk8GV3iH8PJ503KhKnBUcSlQFODQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STFSL10R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8331E606A322;
	Fri,  4 Dec 2026 14:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STFSL10R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7971F000C2;
	Fri,  4 Dec 2026 14:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392904;
	bh=li9iQ7MOeKivvPDLhob27z7RvACIrxeCgmaInrilpcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=STFSL10RvPO/1h7zxMsXaDASAHMqu3OiKJVS2wk62PvdF3d9AFromNH5iJ8Njt1up
	 TAvj/gOYcIaw4xDD6Ud/cto0nyB+Rmrr8TkgwRH89oF9M78ox5UgpLaHmS3BygWb6J
	 BukuuvGNh2NXiThzqHwwm0cDbebdAB/qGsBye8eZSNh5mzuG69aHRN2x32l86Zk6cr
	 TC9KbIL+dACGEtXwJ3YZhHdKin+lKWQNc5lSQ9Y8Q182eSE0caRgZqPM0cvcDCuALO
	 9XjRKEB3R4jCP1lJkuTUs0zQJPb02Io4VAkbcYXr4+0BqrAz0bFHhNNgQEszJp+2U0
	 UQ1/qNPhRBirQ==
Date: Fri, 4 Dec 2026 08:01:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Minda Chen <minda.chen@starfivetech.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org,
	Conor Dooley <conor@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: usb: starfive,jhb100-dwc3: Add clock
 number limit
Message-ID: <179639290256.2789204.13656273680684769174.robh@kernel.org>
References: <20261125083736.50606-1-minda.chen@starfivetech.com>
 <20261125083736.50606-3-minda.chen@starfivetech.com>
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
In-Reply-To: <20261125083736.50606-3-minda.chen@starfivetech.com>


On Wed, 25 Nov 2026 16:37:35 +0800, Minda Chen wrote:
> The JHB100 device-only controllers are connected to a digital PHY
> adapter instead of a USB PHY, so they have no reference clock. Only
> the "main" and "bus_early" clocks are present.
> 
> Allow two clocks for the controllers with the adapter region, keep
> requiring all three clocks for the DRD controllers, and add an
> example of a device-only controller.
> 
> Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
> ---
>  .../bindings/usb/starfive,jhb100-dwc3.yaml    | 22 +++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

