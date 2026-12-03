Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269733;
	b=r7uJyD1FF0AJ4k5rc7mpm46yP8ME8285fz+T/RZgZQ++/rMOaIwcXna8xjMYKfjbtx66
	 wIUeR9RsQ+D8ygR3ZQJUOYjprAVbwP+627NzY5RcFp4PNvHj+PXKdTrDw78cU2w+6qkLR
	 ZE9Zor8zmf2OScy1xeRCtVBqCZjNhgRJw00AWqbsa7AQV9HkQAxuWf0KIHZ+Ydihdki9P
	 zy9gckXe4iRlWvxrtWMv6obh85A5yZpzOVCU18Yl10cG4/YFrLJ+w4fN2/y62Dn6N8Lia
	 ETrx8He9jeWZKXV5+hp8aEAw36uYCKYJ/aDy8oZdy60RpWdDzXvGaxUuIedYIGYCQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xg1yhZaAdOFSoLZtFsa+mEwiJwYvJOMLKYjuaC8jsDA=;
	b=WWh3oEgK8zW5iGe0Yiine12H/2xKo5FjptdCZv5D/8+r37eO9m9XhH8V2PwQXRiWaYWf
	 DSUfVd1CZHucWa+IERP8BzdzAkZG9XwSOm7yo6F6bRK0agXEmgQBMqCoKbeL9yaibw/FU
	 HvqdexEBtJ+6B0eDq5fbWbsPlxqlO6lEOENsJwsqseBWxQL286TN+ui7DnhK++1y20YT6
	 5YNpEayJTVQF2bEeOdavcjt+20I69qhIKyEgQtWte6ScRGZH/sK+Hyuvw10Eg9JgQL8ER
	 KmU8pNmOcI0ZQ2x8M2cYZg74AMAuejQYP3A/qxpD7/oBHApWJHKafe+mMckWZJf2/dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRI46APv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EB0606A685;
	Thu,  3 Dec 2026 03:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRI46APv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EE51F00898;
	Thu,  3 Dec 2026 03:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269732;
	bh=Xg1yhZaAdOFSoLZtFsa+mEwiJwYvJOMLKYjuaC8jsDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRI46APvJzyPiBDg0E6O8IrNnPpI/8CL3DbnpCOII0CQOYpMODAKmqgCsPSM0W2fZ
	 i0BG08TJ9QJxUGXtnu+6ed7IMdAMfNkBUFPbf1c+FkQMumpCY1GnJSgx+BL6b/Isb2
	 fKnegralP/Z7OwfLbkE0wlC5fyVRji0QxGgD86L+A34ryfspiCRvvyR+ngSgF6ZgjW
	 fohM+zfD33AtEmO3Gj69UAebyw+JO/s+S+N1v/XtvtvgpCE0dpjcfcA1Rwbnvss/tZ
	 46pxB1LAtUr5/VI0BeQwP8p3RU70uw5UMzOHHLMZLjBQYvhukYuzfz4+qS0XorrHiT
	 otfHdTO/jZArQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Use retention for USB power domains
Date: Wed,  2 Dec 2026 21:48:21 -0600
Message-ID: <179626972577.564856.10860094564185181006.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
References: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Tue, 17 Nov 2026 22:38:30 +0530, Akash Kumar wrote:
> The USB subsystem does not expect to lose its state on suspend:
> 
>   xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS 0x401, Reinit
>   usb usb1: root hub lost power or was reset
> 
> To maintain state during suspend, the relevant GDSCs need to stay in
> retention mode, like they do on other similar SoCs. Change the mode to
> PWRSTS_RET_ON to fix.
> 
> [...]

Applied, thanks!

[1/1] clk: qcom: gcc-shikra: Use retention for USB power domains
      commit: fa1dd94e3c296a13b7fa3a85fa1b99533a50d21c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
