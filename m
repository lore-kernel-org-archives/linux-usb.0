Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899542;
	b=N+0tOq182yResVUkFigk/MVTpzA0Q0+eSbdYeC7rKVxsywaLHc3x0Q0r9UB1IaYzbF7n
	 AIAmjtbzyJlb6mHDVLiRz0IYNnnBHPXOzcyJU4ZBmN2Me4NxLFaHNeqXwZIM1VYqNio/D
	 Jhqne5bsu+uGfdnh7EAsI7g8kb9WtEsQuJXSOvAYGOCW7QLHsRJ31/T9bD3yHtSzm0Uyy
	 sqkMCwvmhSiiYf7158rM+Mg+dPZh9mHJKx+EmrcqUO+W0hKdfnvHqQyL6lRN9x3PTi9/P
	 /tygSa2kdSik3kOXrfx3ISGiiSEyjFYDfwUHZ6hQR2ODghImgjJ6zs5j16STlgtVotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
	b=yq0svTw7UrdoJZZJunoDmdeT6u/j1djLZIr0xQKg6dfhf8CX3TO4GLuDboronfw6R3OR
	 uatccgrK+Q3pcilRu4WdF6QL5+00tyCmy3Tu0jKSitOSPDazMZADnD2bmxz65tchoeIHw
	 SAXDMWhQqvEFcbSVXRAo2jEay3XwCgdPb85oTym5BaEyJ1Y2miUhERgbsq6OXJ2yASfKy
	 beqpG298GjV8KBC/5O3nlqWfLR5hZblFoL5f7eR2hTMCXoWM2S0NHK5PeBRcvunzI0AOe
	 i1w4lztYPO/dZhxcMgNFIHPMtUfyEgw3kLmo47WjW/U0L1VUXchaj7ZxcbRJPJ3LSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/TmZ0fL";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E846606A696
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 14:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E846606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/TmZ0fL
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so22003751eec.0
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899540; x=1799504340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
        b=Z/TmZ0fLFzGQb86slzYQ8pJDoSodHbkk1DGdXiAh+MKNTWu7lOdxUdibND7bHUPNGp
         oFy13FziMMFKcDXpjrq9QjdjKlAPzJIY5v1wgcvz+C29WVoBW9zGzwjhEKci3EYzjlLP
         RduiOlhF9MwUdu2ALiA4GfKVZdxIfDmqVqL08h6p5i7rbp40qEobdnrZ7hyZMA4DlD/1
         /BY+sDUojXf4yUKU2x6nO6utDcC1Ko39/YzLxUmmIX1LSXl0uYNflF3BRbJCt2xrQmG8
         kvxfszZQvGXaLywCuwwc18GzVMU6TB4Ecq/Z0TVpiKTYP5Me9BfV+HFcK9+UXZYwW8a0
         JTmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899540; x=1799504340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AY2JypTGEBn0xgQYhuvTsHR7iONDYdRUgf1CPLDDEvo=;
        b=dthTE0tLW4qXsHqF0R9zy3FKgmBmEvF27ssMQdmIFOQNvapLa3RCEHm2ZQwtYIdmVG
         O5cWvHmG90jv6H7r/4UCSkSqZfaexcsQzIVBsFB1ig8kPpChjd6TsfmlW13xAdzTYhm3
         HA0Gy+JyGMuMsjlfI0nJQIhPEc3imdtkOVzRhJhm6e0gzwyy02P1CCSSsWlc1IjfBXG3
         kcQC2wAT4hchw8lg4l/8m/0ihxg7zX7cprxxQcc/O3OeUHhKXNyWFhXOOEMhkVWkHXp3
         mRAHqUKmiABB+IhtMRAbc4QiqgafHGssoRv7cyToD3B8YaZ7JunNjXtGSbtBjOKF6L5O
         2pRQ==
X-Forwarded-Encrypted: i=1; AL+hErFzSyyBBRFnuQkJtXPIVk1uxI4FxLZZaJmuefPtiyh8F9OXmkYU7bWzw/TjJc0OIEMCUs1YhZxkGJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ST2F+4P05QEB0rqShKmvZypuDwuei6z/xQPgQJzsoX5+lilU
	QS5vTvVVCfXU3rAvCZvJQXz/FAj8+og6gMMlHJApjeopGtAGLEQqSUa5
X-Gm-Gg: AZFdTZfKFx1/OtjKi6j+fwXpVx6OONWkn6n8+bTcaGaxn621fWMeYDr3OKCovdcj3Ec
	sUkmXpLXep27usN+hB2sY8aB1OWHCXSHNtIJVeKfVt1A5vXvGsVN2aItAES39maFVXhqd7G+tVU
	WqjHRUlDTV6J1uCHHO3xDaIx8RSk8emv9btBNR1zsGGhEp3PvTzNSLXICmanX51VaNMjYfuINN7
	9WYhXkEFv45/pxXC/aiv1aYLl1cBGHvnP7MqtCYeTip8ZsXspSAibNkPnYOL7stRjU3vtEB4Woc
	WhcW+dCkSmdC0hYE+wGIh/YOX5IaUuTGPEaTIk71CaRADJNZY+tpRJqsSdmFAA+x4mbPC0f45vF
	MzBytdw7BXEfPEx+6JBgE/PtlBTvY+7m5FfzQFyORCVBAq5g1ewSexsQLRF8cgmSni4vWL5K+7V
	13zWopv9/tWDWjCnWccYpGincKXPSH+O4ph/NDhsImGmHBlCLywpI1k9qM0ZnO1CN2XXNDrp+Fr
	vP48Z6DTLhlu+he75574WOnKErST60G4Vs5xtc/E6sV3LkRfAe6JroK+3vkoystyUK5aJPTdxyK
	FM/B8Dn1M3padG7diPokXc0iAl9HbJyj6MmyL2X5hGC0uFbPW8JXnro1PbD0lafm757t3UwDbPw
	r4yfYvpmqGtZagGnq1Q==
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id 5a478bee46e88-38d67fef864mr19984304eec.25.1798899540390;
        Sat, 02 Jan 2027 06:19:00 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:00 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 3/4] dt-bindings: usb: fcs,fusb302: Add a supply for the sink path
Date: Sat,  2 Jan 2027 19:48:37 +0530
Message-ID: <20270102141828.202b095509efcde9@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The FUSB302 has no output for the switch between VBUS and the system. On
boards where software controls that switch, the port controller has to know
it to turn it on and off as USB Power Delivery asks.

Add vbus-sink-supply next to vbus-supply, which is the switch for the other
direction.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/usb/fcs,fusb302.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml b/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
index b396ea0ab10c..887f66e7bd90 100644
--- a/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
+++ b/Documentation/devicetree/bindings/usb/fcs,fusb302.yaml
@@ -22,6 +22,10 @@ properties:
   vbus-supply:
     description: VBUS power supply
 
+  vbus-sink-supply:
+    description:
+      Switch between VBUS and the system, closed while the port sinks power.
+
   connector:
     type: object
     $ref: /schemas/connector/usb-connector.yaml#
-- 
2.98.0

