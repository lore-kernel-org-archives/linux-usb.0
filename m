Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212135;
	b=GxnYpW0qui1obeboF/RstfwWrm18BYS43xVCEgjRfvxtkKuVwKORd+UPsjxhPksNLDvZ
	 fRvF3FOVJeoutn933fZ2wsjaQ/SC6N5Iqvh8B3Snq9AP9iHbpX+EBM8BiA+g4hrlyyloc
	 CfHN6kwVkgYWN1egWu52gGSzNS9lWaDvHc0D3ecQgq6kp8gewlN5wLjoLq9BhrT20jd6y
	 uqUISTVh1UVEctPIu3V1Ur0dWvlYNI8t02D1k0tg1P2EW++RBZ6szDq7Ue97bTTxDa3dA
	 /2Qia0IwgUl15rXsA/opVMmIJLklMP6DNWM3GwrzJBDEnmy9FCo67DweG8ArPNwnG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
	b=U6D88DgYEMescpTp0xeHYFD7rgwLC8KoBnbk3Wa6AgK9avBRJBpQ/Fi65Y0SDvbiyGoO
	 R9bSg2AxlBXvm63F5g3imw2xu1gvq/CqlAzb1HKfI9l9NjWbcgL4I4jenws1yFIsbVL0E
	 sy6sMRH+nQnLo+FLzOYJSkLtd9+tRusBEl6pStzy84gUGz8DswjCAgSlwfewXpGboLYFG
	 SxDlts/CNwm3hdMojbpwkYg6H4dQhT2QZdPM7iXCOJqxi1hJKXtyWq/wA5C7Auhwl+Xb+
	 +5RNkkOsXYMssSiU+l13KbFfyO2+dp2wCznsla/HCCVtF/GbCwJ0f7lW4s2vImTBuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crwClxj2;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5902606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 15:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5902606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crwClxj2
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5a104417eso31009275ad.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 07:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212134; x=1798816934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
        b=crwClxj27psIZ+2uxQ6PW0Erk32/tJoOTCteH9demTcjGygiOJmYvSeXEl0CuCGPPL
         tydjZeCSQC5/+ona6dl4JPfOCuEx4PCrNZQX1SbmuUc0loUP6YtIHgR9Fr7474JCg20H
         OQLPDcY+zXnaxzKuVIH4TXKCT4nRpmCbG0C5ULk8FyzR8ZZIprssH5+Y3GanzG38P5BF
         aiavf/YJD7G1//QHWJONmxqrrAx3PZz2jtMxfpg4EN5OvGN2XhrbidIBYupey+i7FvEd
         lU4ivwsFaGZ/CBlQ6rqohflKMecn/3kGg2RhsulvsddQXE2noHCl+l5Al6n5PvOyagl5
         rjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212134; x=1798816934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TK1AwJ6/3rsBdpKmgSHx7NOwlgZq06j49tfE8ITeTnk=;
        b=oAGnY2TsDgg5OsLg5JIvRz9a8qV/b3JRWuNwKnXpl/WgmN0G1iaBPB4kDRWqOzb7Ao
         rxNxltdFWINSgqx9YAIVQ+T0Hh7DW2Tey+SB/AjttI0WVAqAb7m1U2OuTElIilPrC6Td
         2DVzIJYXXuxijQsrpvh46eaA2Bcr0wyhGhyTR+FwoPEeBl1XRRFZ8i+ps7jD6mCD0y9u
         YG8km0T60wNu0zLYTOWrKjxJzvacR+1bLEM4Wjf81xXVtNHg6qFPBx/dYhjsxBL9+ftI
         Q2KuqvPMcWx2C/P3tNqkmlkhtwH0K4qF0O6aZKlaqAee+gjbf2CqvX9SQywJOCZuQ6Pa
         23sg==
X-Gm-Message-State: AB4q+uE0gmrwn15iEHayu0WVfcAlKQBRS8PMbcIvWKuPJ37ajmBV+Whr
	Db6WpaT0lsYXZiPxvDGcc5Q6LZcY1s6qcV7dg/e9paNL31HV23jpyb2q
X-Gm-Gg: AZFdTZcplF8/Bq4Bo7mLsnNFehr7G3mUcFWOPSCUooSaciK+3oRwn4WhGqJwbJ9xMDm
	zjdxN4ue+ylnSTC8Uml8Rj72aAkHJfcIISHHZwqKS+VlOiAIoFiIUxJvCVdDSPNgBWepq7z+zwr
	MEU2cRXR+cj79JH4Ca78q9Xx5GUJ7uzSmgkYSx2s8yrA+PxFgpc73QutR7fE7RvSBhRgC0yxdOs
	8ghHsvnC9cbbaUqZlX/wEZUmp/3siexJgnnpf0V8u5L8s9d6Fh1Ff1SeQXskiLP1moOqIWsYLWc
	aMZuXyKZmwBa1Xu+gl50HOWLJOEnY27Llfwe/UcuiOfJsJ/76KLM5yCLUHvjr+7MZH2lu8NjmpL
	w3fuGER1NrZYwJNN6T7mChcD0zvTVaKeLdZK5THCe3tim6+bqJ1tX3NgV7bgTzrJWifXdisG9OX
	J/+LIctqq8IdFAQq/U4nc8iXS7q3eKOrBl1WWVkBduVPjkHbyyosSQinGQliHqNmAzOAKY/GMki
	YaHryv9Vj+yxILaStEOaDXZIPsHetl79DAP7+IfB6xndzHaMFLdzbiqZFrWVIMTw0kwmGoFbJbo
	369zqlQh2QrOo+uSwbHDfx4kIdwyrY4o8trjGI//4cS0PK0=
X-Received: by 2002:a17:902:ef12:b0:2f0:c1cb:c61d with SMTP id d9443c01a7336-2f7659eb464mr84925905ad.33.1798212133986;
        Fri, 25 Dec 2026 07:22:13 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm15217727b3a.26.2026.12.25.07.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:13 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] usb: typec: pd: EPR AVS APDO sysfs support
Date: Fri, 25 Dec 2026 22:22:07 +0700
Message-Id: <20261225152207.1323917-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Heikki, Greg,

include/linux/usb/pd.h already defines APDO_TYPE_EPR_AVS and its field
accessors (pdo_epr_avs_apdo_min_voltage_mv, max_voltage_mv, pdp_w, and
src_peak_current), while drivers/usb/typec/pd.c currently only exposes
APDO_TYPE_PPS and APDO_TYPE_SPR_AVS in add_pdo().

Is adding APDO_TYPE_EPR_AVS sysfs support to drivers/usb/typec/pd.c
wanted now, or is it waiting on broader EPR capabilities work?

If wanted, what sysfs naming do you prefer?
- Supply name: "epr_adjustable_voltage_supply" (matching
  "spr_adjustable_voltage_supply")
- Attributes: maximum_voltage (%umV), minimum_voltage (%umV),
  peak_current (%u, source only), and for PDP either "pdp" (%uW) or
  "maximum_power" / "operational_power" (%umW, matching battery PDOs)

Thanks,
Cong
