Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211268;
	b=tkvnI/OGxSBOQntqLtV4RZh/WUqFE/kouKQS5FY9fcYw7q47HvKKLpyRCePdcnym9ebo
	 lB+m3WcjXWVSMcpgfbvRSTUiQDjcidEZC3Xn8YzLbVOTQ1xfjwJAedc0MvRhztDsg90KP
	 LUkbxIW7lkL/WHmBSsLZuLmHdJrFPJEOBo8MOYwc9l1UfvMrtA6PHQr8H7Yx9g9MJ93Et
	 7UtdeyxVDsTvKiej6q9M9a8CbGKQ08RvhWHZkrgCFe3Q/cfrYVgcXRdDz2k1cb9M8Sr/f
	 5uimvcw9grRTD3oBdSTJuU2p1w3PXxrzfVXIfC/JyGqEQGDxVVSBRRk07C0IKgAKVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
	b=ndstr5kxBDzixLcL2q75oOgFlUGkUgPkr8nJlWiplWFAEoMXj1gp3l2CUDS+TS7zVIg+
	 tpwYn2anDI72/qgc8qwqVxxza9HRW+rC4IGFwENqqI3CcBwnVvCkSHq1/63zxBWFO76Ir
	 yJA8+JmJvw/5ofzv0ngt4WTfKBu0dOTInT6Q23IRJ2oUfISeIS83w7tD+kN3ygCdObfTz
	 jwZ4ognyDZw3H74nkxuKtvDKok23BlGCKKl87kCoC+BOAKn5SCNThHb30WH3v5I7QrzFG
	 pt72GjScIX4Ue8qQN25VeWDpOsEtdPjXldmbBnUNI+542zd747r3WhYkXtzM/iV8dSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpL4MgIZ;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32476606A32F
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32476606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpL4MgIZ
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1922598a91.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211267; x=1797816067; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
        b=tpL4MgIZgOSZprpTNknLgYntCIWb2kdhrSQB+01lxJcbI4t2/e6jHu2YBn+8yoneMy
         K3NneA6Dgz8hcg6IOiOkqeNLO6+5hMWPtaTAzxyALm1V/vHA08VEeDfQTuP+bP2OYeLt
         ouUM+sELnD2qCztIj3s1LPKNbFLWxS7CLk6+WVXwqVP4lVpRuI7Mlqw5LZMTYfJ894Qc
         PjMPvZ1ul3DL+PZsDHBI3SUITDyDi/jKf6Jy3j8Yr4dpcuQvqqiiJ7WMRq4S7lBGvrKf
         eil2q7lrC3BZCSjBH/xcbwctmf8QVHw+ZqgaMvnSIlcRqlRp4NIIDOr2OKpigKtOeuj8
         ncNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211267; x=1797816067;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UGKKZxxlPqemyZZwNRI9DJ0ELrZ2SxN542p1LRqUHi0=;
        b=BizqeaC9Spn0EGyiGIxvlEoP9/gflLCEN4T0wgbHq/DYGjWsY61z9kgt/wMKdqaGoB
         Wx1fpuCeCVM8CzRFI5dfApalTPg/ukvIG9EMNzqEyxc3ftmWnhwizxOOFtTuuvqSV2eB
         ITcTpXtdvo2fT3K+DrgLRmPCS+dOSI28knSPmvRJltMRcFbuweNDYQiOAttKgmAYC+QW
         kLH7SSSb3XJB1CY0nQIgFDPK9bD9jUYmQT93pLnKQfJG/RG7JA9NUbR06loHdEZpJOKg
         mW/fwstwTAOUd13MVcfKqakJnr48WHjEOc1tXmhLoxVA3KikhPvnq/zqw+gQhAwV8T72
         +1dQ==
X-Gm-Message-State: AB4q+uEkKE0BHebKJBkj5NjZQ9BYSZ9eJSxLh1W+0cWY8txC0GpobIbI
	3G7Cc02HplO1dWmAXOpV9M7mYCXmVAvbXYlwpeJ0CfpScPkCpJ88QKSI
X-Gm-Gg: AZFdTZe0SJboPsg571ss+QvH+fMHz6kiFFbCvkzK3Z+nIxTCPZOoWf10WCGA7ukI6Mm
	jjbL9nKb+41YBYPNIVq6F9KNvGb6NuwgWOGOz4+aNDT6zbOAx7HzuB7jZshMgqIM415uWHN6Kp9
	yznjBcVEProoHZvnNES5Wl5s3fMX5AY4TDHtNSTqClVl1SYkjamE/pr0LcvXnvQgZkpNiHlvm0o
	EK6ghhaem0yw7ZTFo2EbrVQd7gQig18fCrNWPEO4KiGeh4OvPkVb1B4DhGJVilAR3lGcB9yin2H
	ZpmPj+QUwRiVHqjykGmsJQ9E6BMnIcrq1dr/XG5BSmQYo40HKuPruvX835ZBTsGiRWnFePt97tr
	rF+4s1d6t37WLKpYB0a3AkOgz0vdX+W8fsaNn9MnUetszVxeDo5x5QUXLYwWUHEtbKuULxz0C8A
	uquCMS6GIWE5NWagd6IBdNgoCIvV0Jnrl7oXFlKvIWP+gttWKndigvwqgCLcNwkJ3QVNCDB1qKM
	GkbMCnmgyiErW5WLNFYK+8huW5Zwly91POWxUcg55FR+9oXqkegqCKesHFm5ylj059+617iNcFE
	6dsvHDt56Fs9YnzxA0rkfWfHIFtcMysZCKXRBOaKv3vOpbt6PMVPaPCx8A4xgCfPeb8mJHrWp2b
	6b3mIY81dPq4lP8gk0J6boBrtF8EX8daAqQ4=
X-Received: by 2002:a17:90a:1542:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b8e9fdd213mr3191902a91.15.1797211267443;
        Sun, 13 Dec 2026 17:21:07 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm2060593b3a.37.2026.12.13.17.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:07 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3 0/2] usb: typec: ucsi: gaokun: Report HPD low when leaving DP
Date: Mon, 14 Dec 2026 09:59:48 +0900
Message-ID: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

V2hlbiB0aGUgR2Fva3VuIEVDIHJlcG9ydHMgYSBtdXggY2hhbmdlIHRvZ2V0aGVyIHdpdGggSFBE
IGxvdywKdGhlIGRyaXZlciBjYW4gbG9zZSB0aGUgRGlzcGxheVBvcnQgU1ZJRCBiZWZvcmUgbm90
aWZ5aW5nIHRoZSBIUEQKYnJpZGdlLiBUaGlzIHNlcmllcyBjb3ZlcnMgdHdvIHdheXMgdGhhdCBj
YW4gaGFwcGVuIGFmdGVyIEhQRCBoaWdoLgoKUGF0Y2ggMSBrZWVwcyB0aGUgcGh5c2ljYWwgZGV0
YWNoIGZpeCBmcm9tIHYyIFsxXS4gT24gYSBIdWF3ZWkKTWF0ZUJvb2sgRSBHbywgdW5wbHVnZ2lu
ZyB0aGUgVVNCLUMgZW5kIGxlZnQgYSBzdGFsZSBkaXNwbGF5IHVudGlsCnRoZSBkcml2ZXIgYWxz
byBmb3J3YXJkZWQgSFBEIGxvdyBmb3IgYSBkZXRhY2hlZCBwb3J0IHdpdGggbm8gbXV4LgpUaGlz
IHBhdGNoIGNhbiBiZSB0YWtlbiBvbiBpdHMgb3duLgoKUGF0Y2ggMiBhZGRyZXNzZXMgdGhlIFVT
Qi1vbmx5IGNhc2UgcmFpc2VkIGluIHRoZSBTYXNoaWtvIHJldmlldwpbMl0uIEkgcmVwcm9kdWNl
ZCB0aGUgbWlzc2luZyBsb3cgYnkgcmVwbGF5aW5nIHBvcnQgdXBkYXRlcyB3aXRoCmEgbW9jayBi
cmlkZ2UuIEkgZGlkIG5vdCBvYnNlcnZlIHRoYXQgdHJhbnNpdGlvbiBvbiBoYXJkd2FyZS4KClN3
aXRjaGluZyB0aGUgTEcgbW9uaXRvcidzIGlucHV0LCB0dXJuaW5nIGl0IG9mZiBhbmQgb24sIGFu
ZAp1bnBsdWdnaW5nIHRoZSBEUCBlbmQgd2l0aCBVU0ItQyBzdGlsbCBhdHRhY2hlZCBhbGwgbGVm
dCB0aGUgbW9zdApyZWNlbnQgbXV4IHNlbGVjdGlvbiBhdCBEUC4gT2YgMjEgcmlnaHQtcG9ydCB1
cGRhdGVzLCB0aGUgb25seQpVU0Itb25seSByZXBvcnQgcHJlY2VkZWQgdGhlIGZpcnN0IERQIGNv
bm5lY3Rpb24uIFRoZSB0ZXN0IGtlcm5lbAppbmNsdWRlZCBwYXRjaCAxLCBpbnN0cnVtZW50YXRp
b24gYW5kIGEgc2VwYXJhdGUgb3JpZW50YXRpb24gY2hhbmdlLgoKQ2hhbmdlcyBzaW5jZSB2Mgot
IEtlZXAgcGF0Y2ggMSB1bmNoYW5nZWQgYW5kIGFkZCB0aGUgVVNCLW9ubHkgY2FzZSBzZXBhcmF0
ZWx5LgotIExpbWl0IHRoZSBuZXcgcGF0aCB0byBleHBsaWNpdCBIUEQgbG93IHdpdGggYSB2YWxp
ZCBDQyBvcmllbnRhdGlvbi4KLSBTdXBwcmVzcyBhIGZvbGxvdy11cCBEUCBsb3cgZm9yIHRoZSBz
YW1lIGRpc2Nvbm5lY3QuCgpUaGUgc2VwYXJhdGUgb3JpZW50YXRpb24gcGF0Y2ggaXMgb3V0c2lk
ZSB0aGlzIHNlcmllcy4KT3BlbkFJIENvZGV4IGFzc2lzdGVkIHdpdGggY29kZSwgdGVzdGluZywg
bG9nIGFuYWx5c2lzIGFuZCB3cml0aW5nLgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LXVzYi8yMDI2MTIxMzA4NTMyMS4xNjM2LTEtZ2V0ZmV1c0BnbWFpbC5jb20vClsyXSBNZXNz
YWdlLUlEOiA8c2FzaGlrby1vdXRib3gtMjY2NjY1QGtlcm5lbC5vcmc+CgpMZWUgWW91bmdqb29u
ICgyKToKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IEZvcndhcmQgSFBEIGxvdyBvbiBwaHlz
aWNhbCBkZXRhY2gKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IEZvcndhcmQgSFBEIGxvdyBv
biBhIHN3aXRjaCB0byBVU0Igb25seQoKIGRyaXZlcnMvdXNiL3R5cGVjL3Vjc2kvdWNzaV9odWF3
ZWlfZ2Fva3VuLmMgfCAzNyArKysrKysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAz
MSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoKCmJhc2UtY29tbWl0OiAwN2MyNTA0M2Iy
MzM4MzRlZTBjNDA3ZjQxODc1MTYxZjRmZWExYmI2Cg==
