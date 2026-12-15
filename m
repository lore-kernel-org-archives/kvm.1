Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341343;
	b=slQ1k5JwZTVHgz+JepZP46BS99XK4kKI8AvFh1gr3ZcwxiQZ1EZ3NfCeSFOHgeKwapD2
	 h4tgfuVOf7/nfZk+hdjGkPM7/xBAMaxyNem/Z07B4PFZ9c3dWM6KNs1vtmuY2yrTxQt0D
	 RQ/trGTuNxVGwQwMsN9RROCUUwCFiotg+2ATZmWO+XG7S352hFyb3kfk1W4V/3Rjx6el6
	 11QWDpvw2K/chtTZboJu2SgsvaInqj42ErufS9tpqRNhJ4I7p8XC+Z0tLmw293UzEsqX9
	 9bCLfZYoYpIrBLu3OOCXvacrzlQDHglPhCTULBqWMN8j6ZmMhTPlzKKL3z+OggkeHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QWqNoxtvSF/xpkfPFiCdEYxGAKXDUJWcr0yaRxXvfUs=;
	b=0LTqq5o1xnqlb9Jkl5JY4jaH010IJYDl7KS92JaYo7tdV/bzrqf/uh2+FC93+UZcZD+X
	 4KQ8s+IQGMDoID5C8TrwKuEVCXIGY/SMqMoMD+95Fnwu1FQXk+sxEYjwXzXPtcKMf1eOh
	 oyv2pIi3kfOuX81GBOD5caGZZgxUvwKuQsGQYtflwvvULGMi7/f8v5UUDaYKoQujzGqj9
	 ribGGNG/dMmu4VZW15zYN4NQETBhrEb8x9kj6KC3pC2+/5BG+sln+t/ujM+TgZrLVSlfH
	 4b2GeBZau8WLiLpIuw9N+VVkKoS8H+/TMwNcUxXNj1b8OR/J1BP4GALNqtv7rdaQlOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="g87/UfiM";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75CA606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 13:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g87/UfiM
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0cvs3135567;
	Tue, 15 Dec 2026 13:28:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=QWqNoxtvSF/xpkfPFiCdEYxGAKXDUJ
	Wcr0yaRxXvfUs=; b=g87/UfiMx6Rf+vkF+MxalgpQOsCuYOAhCz+blbqzROL/0e
	DDh4Ve0hR+cnImyrlkm5jnzFEx/kVAXnBI956czYFjvv04gMxfle/2jEl1rM3vMO
	TZCgGSS707y3lIVISJM74ACNr0ZrIO97NIeoAqMrEO9hjwqlRsdB8FKuy4f+1ole
	UvevFL1pIPsPv6Z6ksQJluJYIkiUGjdIFF8nSXx8WSiVMuAP53hE3fD3YhPQcwL/
	BxLL9h8Ei177P8/LDBmQ4iNYyLXV0I5O/BG7mncdxepfxpIPa0BQTzIdQz1N1vv9
	Pg8vco5SOdtcMrsqGZ41xXTVTjCtRomcfJWxYsLg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemfhau-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:28:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4dVU1379250;
	Tue, 15 Dec 2026 13:28:54 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghbut-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:28:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFDSq4e64881126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 13:28:52 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEFA558061;
	Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 930FF58060;
	Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Received: from localhost (unknown [9.68.11.134])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Date: Tue, 15 Dec 2026 14:28:50 +0100
From: Bjoern Walk <bwalk@linux.ibm.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Paolo Bonzini <pbonzini@redhat.com>,
        "open list:Overall KVM CPUs" <kvm@vger.kernel.org>
Subject: Re: [RFC Patch 2/8] kvm: Add header dependency in system/kvm.h
 explicitly
Message-ID: <20261215132844.GA66580@inux.ibm.com>
Mail-Followup-To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
	qemu-devel@nongnu.org, Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"open list:Overall KVM CPUs" <kvm@vger.kernel.org>
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-3-bwalk@linux.ibm.com>
 <875wwuiumv.fsf@draig.linaro.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="SUhV9RKu8WSaIACE"
Content-Disposition: inline
In-Reply-To: <875wwuiumv.fsf@draig.linaro.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX94YD4Mkdwsp6
 w5K5V/RN9ec0GQkZ1GGF0nWlPTc3ChxpkwxOeozsRQTt3vmzhNxu5Gb0rDdD+poCQbrh9qQzk4B
 YMYkM5inVCHlvPFG2Tr5g3WdVN2zPxQ=
X-Proofpoint-GUID: _eCRwhBObr1xl_0bKwrIrI94uUbMcGMB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b214096 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=KKAkSRfTAAAA:8 a=VnNF1IyMAAAA:8
 a=5M6QSSPz9rUKT_Y5kJAA:9 a=wPNLvfGTeEIA:10 a=1uHT5FaMBuQJB5W1sg4A:9
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: _eCRwhBObr1xl_0bKwrIrI94uUbMcGMB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX9P5NTqW4mhc+
 +RWjcBCALPfeBXT3BAcXbg8y3d//cOsjjTzULMeBQa1KcKQ2eF0I7pY3MT96vCw7xpnXfxZ5L19
 um2t0hH6ujcNS/S5yrduQIHdEvC2M21Zf3MZ2LGONKP1CdtyAzWulM55J+xwV0ZXNn7FwtbjCsM
 T0rLBrR7rn4ui+XGGnrbwZTV+VaaZmPVBE+Yk6Kzlg9PrOrOzbaK9OaJPSE2iFY4daYTSncnXLM
 6MTe4D8VfblGv6EXL2SbX7R+Zwsr3oZhuqFN3mgm55oXe7LnVdJfbd2XewsnzctFZIpgZm7QjTQ
 GziN4wBUOD4DRKopdc/IfxXlfa35H+sABnlMZ14pRwIYhAT2b9Hr2lhJUJ6Uza/ee0SyEp7AcDT
 GAxwo4xmB0+v1KG63SDtxDrHaCpyfGaJDfzosLnqMFgDm7CW64UVLZ2Up/MR5uEaBHzDWxkuEKC
 0UUorNaLbzgTfLspujw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150051

--SUhV9RKu8WSaIACE
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Alex Benn=E9e <alex.bennee@linaro.org> [2026-12-15, 12:41PM +0000]:
> Bjoern Walk <bwalk@linux.ibm.com> writes:
>=20
> > The target-specific code in system/kvm.h requires definitions from
> > hw/core/cpu.h (technichally exec/vaddr.h for `vaddr` and qemu/queue.h
> > for QTAILQ_ENTRY).
>=20
> "technically"

Thanks.

> but this does raise an interesting question of why not include the vaddr
> and queue deps in directly? Looking at hw/core/cpu.h I can see there are
> some stale includes there and I worry about including cpu.h for side-effe=
cts
> even if its unlikely the vaddr and QTAILQ requirements would get
> dropped.

I agree. There were some side issues when trying that and I just took
the lazy approach to get the RFC out.

I will tighten the includes in the next version.

--SUhV9RKu8WSaIACE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iMMEABYKAGsWIQSI0ogRa/W/X72RGmb1TY03qWm4PQUCayFAjBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwwLDMxFIAAAAAAFQATcGthLWFkZHJlc3NAZ251cGcub3Jn
YndhbGtAbGludXguaWJtLmNvbQAKCRD1TY03qWm4Pf6MAQCRHCOOrLAfrUHUfs80
cxGTiydFe9TCYfbM4ZSDAVCqkAD+O1X1VRuVeJCFAbdLd2EoFpr7pcPncNP+R3ui
NWo80wQ=
=7+W/
-----END PGP SIGNATURE-----

--SUhV9RKu8WSaIACE--

