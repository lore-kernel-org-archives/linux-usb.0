Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482885;
	b=iV3UEa/Ep8ZjbXFjldhZbQtwYDipn6BcGDsZJ+S9Qr/1q281GREj8UksRabC6B8eU0/l
	 SRaHhVHXA81l69rBNmeB6kq7m5xedtHsPZm9zpfJ4o+eM8ZpY2zffULwVEYzUBkaBH0xB
	 lQp9TzMU2ETXHZunmB6PbbPlA5KtO3MNqLoqtIIgFjjyz8Ex/K1l+scQtwD212akdPOlB
	 dB3u3gHNqNTMNzGL1geJ7ABVkdZCcKQyr8NzozikYnJkFOMfFjOFOytGvm/vG5oxk4Izl
	 G3tfpbHe2InCwaIHoukIRvF6YuiQZo1EYK+vugnxX88XX3Px7WkQmMZK/6daODTXoJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
	b=c0EjoMe3Ak/eOOHYyNLnLAmLuskhV9b2p9qGa+B/9K+Jda5rkW5DvJ2rooRSQBdPFXg3
	 OAz5aaU8KDlwptP1qJwlaIUNbvlCO883/suHT3YOwrw/IOXzSDIEjaURRId8AvQ0StnLd
	 FxbXXvZx8rIp2Iff9M11EQtAmihCMv69ICTt8Jxz+u82wd/wctzXO9sA30XDcPynbmcXc
	 EtWLfaX4RXtLtGSw0Qbivlqn0B0Df8KAq8jsbhViEzj+BgI+0A4wAB3P7bNsP8R25hpVG
	 g6iIC04ofu2hByt5M8Itn31dIvGN9smEEURDoivBUncRcNsnrzcmgLLW4CVOxvUrQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QO8484si;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B0F606A690
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B0F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QO8484si
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so6133551a91.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482884; x=1799087684; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
        b=QO8484siMjzBWWmUZvctk3N7GwQvDBNajsjbwmifGdmyvHtu0BOrx1EfBbpDJ1tEzF
         +r4HQKsJW7OqA3LDZ/FG18L2D2xzR47CCPepWjWbuVhfPH4WwjUcSZfwFhB41jepvPZq
         nbmUZZ+4/pPXsZpqFZ7TiLg7eFQEl3x9azK72IqlMz4bYknv9xuDoeLRPhJZtFqbg73o
         CA45t8kkrx56Ks9dEBgHEWdhml73PJDyrHujbLnEgwx/mDK2yxVSRGDmhf1eCTV3RY2a
         Be8+mSgTkGXLdJB+6T4/DRvjrBFCkYwDgRqgdAm5vZV4dL4BjAX7ewqmPsrEsjKrGiXa
         MZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482884; x=1799087684;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
        b=lMvSv4UfhydksVwbTk2S0krVDlBAXuwgv8Goq0iP7OXpk+J+pzla5qB7ozUu7dYS9N
         UyKdWF/qJSeQ1Jy9sGNHQduj9bSJ63iFICGKQda91bdgd8tb7HnQ9PpIvO7JhgiKSaPu
         xr8SW5MqYxNIhRgJ9IbA0lP4X2VpRyZ9kK0DcrhJRQK7UE4sNNZ//JtxrNm0vHetV77h
         xvJwHdQ6RuwG40mtfXZxHE2gpCf975QlpxsT+XDfoHOE/jymrl0BXmkDfwF++t+RhcxT
         6hA0MHwyb5jMOIL0ecKeKN8lzFdFU7tSK6sFKoCTlbZovN6rVQnonvzaoVR8o4aJPIL7
         nebQ==
X-Forwarded-Encrypted: i=1; AL+hErGHJWf7nsk7U6o3S/Y5joyfopl8HqlChRyfioKn3ugOdf/vHW8HU3dh6UAyw6NPH8RwnATjNflPs9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA5z+sookumcUJfyTy0VPICAzmALFe5KnqY6FzvE9tRmoxNe3e
	fb8N8VN8byV22tcISY3Qi62sf+QbVHuZNWSHhzKN3lA/Y/JRsahtAe/OA4ESLbAqsYTXA53Jhwa
	d0iwt0CPYhicTFG1RidaKpT3QGP01s7WSJw==
X-Received: from pjrk1.prod.google.com ([2002:a17:90a:b681:b0:3b8:dd9c:f522])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr17828595a91.2.1798482883759;
 Mon, 28 Dec 2026 10:34:43 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:43 +0000
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183443.3159005-1-rathodpriyank@google.com>
Subject: Re: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Mika Westerberg <westeri@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Freeman Z <SHD-ISAC@outlook.com>, 
	Aico <igotmysoul@gmail.com>, Marco Sousa <marcomsousa@gmail.com>, 
	Joe Curzone <jcurzone@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hey Mario,

Thanks for keeping PME enabled in D0 and clearing PCI_EXP_RTSTA_PME and
pme_poll.

+1 on Sashiko's findings and Lukas's question.

A few additional edge cases:
1. pcie_pme_runtime_resume() clears PCI_EXP_RTSTA_PME unconditionally,
   so on a non-ACPI runtime resume (e.g. NHI/pciehp/config access or
   sysfs), any downstream PM_PME latched while PMEIE was off in D3hot
   is discarded without servicing.
2. pci_pm_runtime_suspend() ignores pci_finish_runtime_suspend() errors,
   and pcie_port_runtime_suspend() only checks bridge_d3, so if
   pci_target_state() picks D0 or set_power_state fails, the port stays
   in D0 with PMEIE=0 and data->noirq=true.
3. If s2idle aborts in dpm_suspend*() before noirq while the port is
   RPM_SUSPENDED under SMART_SUSPEND, pci_pm_resume() ->
   pcie_pme_resume() returns it to D0 with PMEIE=1 while port->dev stays
   RPM_SUSPENDED.

Thanks,
Priyank
