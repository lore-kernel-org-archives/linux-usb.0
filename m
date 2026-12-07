Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650647;
	b=b6DZGe/bbEE57GFx1LWrp+FWQhP0vdbuM2/8BU1WWRPCf1Juq4me+hdsvtApge1C6OPT
	 sx+KLbYzpDSfOWgA3rI4TOuFF71QN0YRdsnTb2BT/X46Pg/M0tQG3KSfA5Mzaj7M8ZWtc
	 QgLT68Odp4PvpLA6XstEag1Rms23NmkI5vflJwiuT069JrZ0caLKtEfzRQnn7EPKk9ac7
	 Wc6x8CEoaCoBO9mwuYk9/ja+Z0N1JebjjtBAdLZXbGyE9fcx54hWD7OoPDK/wlG1yx4fu
	 BuAogwxBEj2nBh8DrQi+WROT/LchF4WrWcNA9N/R5jMfF/GWA13rUBa83X3S3gfTXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=rRXJsMc1islfGRM6IeoiGLXANDrBmI5nAl+9j5m2GWH40yDaP9D56PeXQeHFdpk4IYTO
	 K5r/YDQGxhweF3oqqqD0NR+Jik3SHN7Mgqm65buTV0no421nG/cE4klCGTv79Jr50wi1A
	 JtXmJSwwQ5L1oImswA+A3j2pA9+KAVmyu2FTpa9qzxtzCoxV6z6/cJPfKm6fCI572+7Ao
	 YeFyP8vmKiBAGnysn46Z2janU2vrtpDbNkNTeYsIoq9LxRELWtFH5l6XkaqcYHcD6bS+U
	 PHF5RYMKWah+M/wUsEGQsCp6R5nnbKGD1uWQ+TjMzcdYhUCqQuSJ1tS4Aur9PawF74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B86A606A333
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B86A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OQwqmSzN
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91e7af9a67fso23960166d6.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=OQwqmSzNRI6EGk3/lrlLjN9cB21/ZR3w6zSdBvAyLME1LnHPGEG5nlf1qt+qdNqKJK
         sF/IrmfbZNJmDZP5zFJGNSMHa3SnVXq85j5ztEo7iWMnJbFDiNXH3PeHG0Xgr90s+fXT
         wKrm/xYly4Lt4c9aP/4KLfvaZ6Uq8T36HjaZ75F7RW5oS3gXnMaUOazi/WmgZ9Jck+c7
         aTOutFuh/aGXrbOB24rbKMS5ng49hpVHnLIK/RsWy8NoqsJO4nai15IG2sJ2eUA2XBRm
         0dFeZBd1EfgKvBggP++OyOhbyYkVAaHx9v5zaqfN9pMAwf73Qy6Ubsa+cfMFQlm5Rc9C
         YYmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=y0wdzRFZA8grx8JRJIFq+nSJqfKPO5tOzkP7X9T5V3VNkdsaJa5VZkYoHJtwrcvEF0
         cgHZo9oiN16+9zU1uHxd5pQqzbw4F7NwyN3FIymucfz3v4dT0pgKNo6fvsKOAdVaf9QP
         U1H6Wb8dw85l5ez957gzbNEknmU47XUOvLn+4vMhnYZyGDp8xI0XtNartFmmxWSmXDGD
         /mGR6P7uOwxUkSrHDoq2lMe4X7pOUN8oIwiSmVtEBgkR8JLEhFPnJyZI/KioXCNr4hjJ
         EL1Rcd90XkskbDizuLW9Hkxh1QumWN2eLc+beG4efX2Z+wodyN6K7l7wRIF9umM1aIKi
         TV3A==
X-Forwarded-Encrypted: i=1; AL+hErHGayLp7X1jY4+hLat/3T9Pu7KXKZPZEOGDdr/ihpCko/WV1nH2FtjMUHmyFb/p4PKtziHqQcWOErg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoNEMdWC2G/DCKmv57iVoB0qpctTOynrSmeBAYE3VvUvDCJIXj
	IckB61NXnKMvRkjWM8sZEo/rvqXdHGIxNYdhmP8bti9meyrACeSEVpINDQcRasDkJMc=
X-Gm-Gg: AZFdTZdfBkqRYJ46p1ciKKBD47j+Lbp1mD7La5jqA2enSrqzFraWlPdVumgM405zgqo
	6vJnUDPWiamv+teuligp4TM3trTD99kmSI+XWS7QMmfp9BI7OR34bDgJ1lfWMCBsQOIcYR3tCmZ
	2wFcfb/zzpsMtRQFxfOHLa2eQsdc9YXyOpmF+S73/ged7Ay+oCa99FWH+PTwkgwmCbuVqUB/fyR
	fqQ+yK0yyD2gmrCFN0QHwK0Rpks3koiN4PpeDVtCtsbtQS5zPYrZO2SRn4SAGXW3a1w+YuC+sY4
	gpNEK43oN4nubq/p4itYfwL+vEcMGzMuZLrlVyZSmvYbQDHEpaTGga/rnhofjNfMYNzV/+J02Da
	H4XmmhYKeudPM5e03N3oUg3itRGngnAH+OLo4soICIiuFK4wTHAh7UdGvSWInEijdCmr8e1D6Lm
	2Q/YAxd8oO/XbyjmaLOQ7Q17tTOl2SUIQ60ntjp0p5wC5NEEChXQ0hP79/EMCr7UHMYnQ4JbS8+
	+jlXsLNU8ivgxSzUpK6CUiPHlKCEuCKBiqfg//SnNu3npHp06MkR1KsBHi7dzPA0APPnvfh0LCZ
	uLT2FVcELQ4Wsvno9/nSMFnSw63jOJUh0RrnKrLdLdrC6B7fROmJkeqtL3SU2eXtUv+kdFx67o3
	SVmWtwOFH1AAMfWkmqvDKfY7oOXVsALI=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
